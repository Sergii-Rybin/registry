set(VCPKG_BUILD_TYPE release)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

set(SOURCE_PATH "${CMAKE_CURRENT_LIST_DIR}")

file(INSTALL
    "${SOURCE_PATH}/git-version-config.cmake"
    "${SOURCE_PATH}/git-version-generate.cmake"
    "${SOURCE_PATH}/usage"
    DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

if("skills" IN_LIST FEATURES)
    file(INSTALL
        "${SOURCE_PATH}/skill/"
        DESTINATION "${CURRENT_PACKAGES_DIR}/share/agent-skills/${PORT}"
    )
endif()
