cmake_minimum_required(VERSION 3.29)
project(TypeTreeRipper LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED TRUE)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if (WIN32 AND (NOT CMAKE_CXX_COMPILER_ID STREQUAL "Clang" OR
               NOT CMAKE_CXX_COMPILER_FRONTEND_VARIANT STREQUAL "MSVC" OR
               NOT CMAKE_GENERATOR STREQUAL "Ninja"))
    message(FATAL_ERROR "Use the clang-release preset with LLVM clang-cl and Ninja.")
endif()

add_subdirectory(source)
