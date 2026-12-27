cmake_minimum_required(VERSION 3.20)

project(cli11-bash-complete-port LANGUAGES NONE)

find_package(CLI11 CONFIG REQUIRED)

add_library(cli11_bash_complete INTERFACE)
target_include_directories(cli11_bash_complete INTERFACE
    $<INSTALL_INTERFACE:include>
)
target_compile_features(cli11_bash_complete INTERFACE cxx_std_23)
target_link_libraries(cli11_bash_complete INTERFACE CLI11::CLI11)

install(TARGETS cli11_bash_complete EXPORT cli11-bash-complete-targets)

install(EXPORT cli11-bash-complete-targets
    DESTINATION share/cli11-bash-complete
    NAMESPACE cli11_bash_complete::
)

include(CMakePackageConfigHelpers)
configure_package_config_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/cli11-bash-complete-config.cmake.in"
    "${CMAKE_CURRENT_BINARY_DIR}/cli11-bash-complete-config.cmake"
    INSTALL_DESTINATION share/cli11-bash-complete
)

install(FILES "${CMAKE_CURRENT_BINARY_DIR}/cli11-bash-complete-config.cmake"
    DESTINATION share/cli11-bash-complete
)
