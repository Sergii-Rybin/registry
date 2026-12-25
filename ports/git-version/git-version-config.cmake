include_guard(GLOBAL)

set(_GIT_VERSION_SCRIPT "${CMAKE_CURRENT_LIST_DIR}/git-version-generate.cmake")

function(git_version_add_library target_name)
    cmake_parse_arguments(ARG "" "HEADER;NAMESPACE;FUNCTION;FALLBACK;SOURCE_DIR" "" ${ARGN})

    if(NOT ARG_HEADER)
        set(ARG_HEADER "version.hpp")
    endif()
    if(NOT ARG_NAMESPACE)
        set(ARG_NAMESPACE "version")
    endif()
    if(NOT ARG_FUNCTION)
        set(ARG_FUNCTION "appVersion")
    endif()
    if(NOT ARG_FALLBACK)
        set(ARG_FALLBACK "${PROJECT_VERSION}")
    endif()
    if(NOT ARG_SOURCE_DIR)
        set(ARG_SOURCE_DIR "${CMAKE_SOURCE_DIR}")
    endif()

    find_package(Git QUIET)
    set(git_depends "")
    if(Git_FOUND)
        execute_process(
            COMMAND "${GIT_EXECUTABLE}" rev-parse --git-dir
            WORKING_DIRECTORY "${ARG_SOURCE_DIR}"
            OUTPUT_VARIABLE git_dir
            ERROR_QUIET
            RESULT_VARIABLE git_dir_res
            OUTPUT_STRIP_TRAILING_WHITESPACE
        )
        if(git_dir_res EQUAL 0 AND NOT git_dir STREQUAL "")
            cmake_path(ABSOLUTE_PATH git_dir BASE_DIRECTORY "${ARG_SOURCE_DIR}" NORMALIZE)
            foreach(git_path IN ITEMS
                "${git_dir}/HEAD"
                "${git_dir}/index"
                "${git_dir}/packed-refs"
                "${git_dir}/logs/HEAD"
                "${git_dir}/refs/heads"
                "${git_dir}/refs/tags"
            )
                if(EXISTS "${git_path}")
                    list(APPEND git_depends "${git_path}")
                endif()
            endforeach()
            if(EXISTS "${git_dir}/refs")
                file(GLOB_RECURSE git_refs CONFIGURE_DEPENDS LIST_DIRECTORIES false "${git_dir}/refs/*")
                list(APPEND git_depends ${git_refs})
            endif()
        endif()
    endif()

    set(gen_dir "${CMAKE_CURRENT_BINARY_DIR}/generated_${target_name}")
    set(out_hpp "${gen_dir}/include/${ARG_HEADER}")
    set(out_cpp "${gen_dir}/version.cpp")

    get_filename_component(out_hpp_dir "${out_hpp}" DIRECTORY)
    file(MAKE_DIRECTORY "${out_hpp_dir}")
    file(CONFIGURE OUTPUT "${out_hpp}" CONTENT
"#pragma once

#include <string_view>

namespace @ARG_NAMESPACE@ {

/// Returns the application version string embedded from Git at build time.
[[nodiscard]] std::string_view @ARG_FUNCTION@() noexcept;

} // namespace @ARG_NAMESPACE@
"
        @ONLY
    )

    add_custom_command(
        OUTPUT "${out_cpp}"
        COMMAND "${CMAKE_COMMAND}"
            "-DSOURCE_DIR=${ARG_SOURCE_DIR}"
            "-DOUTPUT_FILE=${out_cpp}"
            "-DHEADER=${ARG_HEADER}"
            "-DNAMESPACE=${ARG_NAMESPACE}"
            "-DFUNCTION=${ARG_FUNCTION}"
            "-DFALLBACK_VERSION=${ARG_FALLBACK}"
            -P "${_GIT_VERSION_SCRIPT}"
        DEPENDS
            "${_GIT_VERSION_SCRIPT}"
            ${git_depends}
        COMMENT "Updating git version for ${target_name}"
        VERBATIM
    )

    add_library("${target_name}" STATIC "${out_cpp}")
    target_sources("${target_name}"
        PUBLIC
            FILE_SET HEADERS
            BASE_DIRS "${gen_dir}/include"
            FILES "${out_hpp}"
    )
    target_compile_features("${target_name}" PUBLIC cxx_std_23)
    set_target_properties("${target_name}" PROPERTIES CXX_EXTENSIONS OFF)
endfunction()
