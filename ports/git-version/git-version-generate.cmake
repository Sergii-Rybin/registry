find_program(GIT_EXECUTABLE git)

set(GIT_VERSION "")
if(GIT_EXECUTABLE)
    execute_process(
        COMMAND "${GIT_EXECUTABLE}" describe --tags --always --dirty
        WORKING_DIRECTORY "${SOURCE_DIR}"
        OUTPUT_VARIABLE GIT_VERSION
        ERROR_QUIET
        RESULT_VARIABLE GIT_RESULT
        OUTPUT_STRIP_TRAILING_WHITESPACE
    )
    if(NOT GIT_RESULT EQUAL 0)
        set(GIT_VERSION "")
    endif()
endif()

if(GIT_VERSION STREQUAL "")
    if(DEFINED FALLBACK_VERSION AND NOT FALLBACK_VERSION STREQUAL "")
        set(GIT_VERSION "${FALLBACK_VERSION}")
    else()
        set(GIT_VERSION "unknown")
    endif()
endif()

string(REPLACE "\\" "\\\\" GIT_VERSION_ESCAPED "${GIT_VERSION}")
string(REPLACE "\"" "\\\"" GIT_VERSION_ESCAPED "${GIT_VERSION_ESCAPED}")

get_filename_component(OUTPUT_DIR "${OUTPUT_FILE}" DIRECTORY)
file(MAKE_DIRECTORY "${OUTPUT_DIR}")

file(WRITE "${OUTPUT_FILE}" "#include \"${HEADER}\"

#include <string_view>

namespace ${NAMESPACE} {

std::string_view ${FUNCTION}() noexcept
{
    return \"${GIT_VERSION_ESCAPED}\";
}

} // namespace ${NAMESPACE}
")
