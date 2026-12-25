cmake_minimum_required(VERSION 3.20)
project(nsmbw C CXX ASM)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
add_compile_options("-fmacro-prefix-map=${CMAKE_SOURCE_DIR}/=")

# The shipped binary holds no code from the game. At first launch gekko-recomp translates the
# executable on the player's disc into the cache folder.
set(GC_RECOMP_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/gc-recomp" CACHE PATH "gekko-recomp checkout")

set(GC_BUILD_RECOMPILER OFF CACHE BOOL "" FORCE)
set(GC_TESTS OFF CACHE BOOL "" FORCE)
set(GC_FRONTEND ON CACHE BOOL "" FORCE)
set(GC_BACKEND ON CACHE BOOL "" FORCE)
set(STARLET_GLES ON CACHE BOOL "" FORCE)
if(NOT EXISTS "${GC_RECOMP_DIR}/CMakeLists.txt")
    message(FATAL_ERROR "gekko-recomp not found in ${GC_RECOMP_DIR}; run git submodule update --init --recursive")
endif()
add_subdirectory("${GC_RECOMP_DIR}" gc-recomp)

add_executable(nsmbw src/main.cpp)
target_link_libraries(nsmbw PRIVATE gcrt_frontend)
set_target_properties(nsmbw PROPERTIES ENABLE_EXPORTS ON)
