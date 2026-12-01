file(GLOB SOURCE_FILES CONFIGURE_DEPENDS "*.cpp" "*.hpp")

if (WIN32)
    set(DETOURS_SOURCE_DIR "${PROJECT_SOURCE_DIR}/thirdparty/detours/src")
    add_library(detours STATIC
        "${DETOURS_SOURCE_DIR}/creatwth.cpp"
        "${DETOURS_SOURCE_DIR}/detours.cpp"
        "${DETOURS_SOURCE_DIR}/disasm.cpp"
        "${DETOURS_SOURCE_DIR}/disolx64.cpp"
        "${DETOURS_SOURCE_DIR}/image.cpp"
        "${DETOURS_SOURCE_DIR}/modules.cpp"
    )
    target_compile_definitions(detours PRIVATE WIN32_LEAN_AND_MEAN _WIN32_WINNT=0x0601)
    target_include_directories(detours PUBLIC "${DETOURS_SOURCE_DIR}")

    add_library(wil INTERFACE)
    target_include_directories(wil INTERFACE "${PROJECT_SOURCE_DIR}/thirdparty/wil/include")

    file(GLOB_RECURSE WINDOWS_SOURCE_FILES "windows/*.cpp" "windows/*.hpp")

    add_library(version SHARED ${SOURCE_FILES} ${WINDOWS_SOURCE_FILES})
    target_include_directories(version PRIVATE "." "windows")
    target_link_libraries(version PRIVATE detours wil)
elseif(LINUX)
    file(GLOB_RECURSE LINUX_SOURCE_FILES "linux/*.cpp" "linux/*.hpp")

    add_library(TypeTreeRipper SHARED ${SOURCE_FILES} ${LINUX_SOURCE_FILES})
    target_include_directories(TypeTreeRipper PRIVATE "." "linux")
endif()
