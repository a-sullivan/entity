# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

if(EXISTS "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitclone-lastrun.txt" AND EXISTS "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitinfo.txt" AND
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitclone-lastrun.txt" IS_NEWER_THAN "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitinfo.txt")
  message(STATUS
    "Avoiding repeated git clone, stamp file is up to date: "
    "'/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitclone-lastrun.txt'"
  )
  return()
endif()

execute_process(
  COMMAND ${CMAKE_COMMAND} -E rm -rf "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to remove directory: '/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-src'")
endif()

# try the clone 3 times in case there is an odd git clone issue
set(error_code 1)
set(number_of_tries 0)
while(error_code AND number_of_tries LESS 3)
  execute_process(
    COMMAND "/usr/bin/git"
            clone --no-checkout --config "advice.detachedHead=false" "https://github.com/kokkos/kokkos.git" "kokkos-src"
    WORKING_DIRECTORY "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps"
    RESULT_VARIABLE error_code
  )
  math(EXPR number_of_tries "${number_of_tries} + 1")
endwhile()
if(number_of_tries GREATER 1)
  message(STATUS "Had to git clone more than once: ${number_of_tries} times.")
endif()
if(error_code)
  message(FATAL_ERROR "Failed to clone repository: 'https://github.com/kokkos/kokkos.git'")
endif()

execute_process(
  COMMAND "/usr/bin/git"
          checkout "5.0.1" --
  WORKING_DIRECTORY "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to checkout tag: '5.0.1'")
endif()

set(init_submodules TRUE)
if(init_submodules)
  execute_process(
    COMMAND "/usr/bin/git" 
            submodule update --recursive --init 
    WORKING_DIRECTORY "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-src"
    RESULT_VARIABLE error_code
  )
endif()
if(error_code)
  message(FATAL_ERROR "Failed to update submodules in: '/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-src'")
endif()

# Complete success, update the script-last-run stamp file:
#
execute_process(
  COMMAND ${CMAKE_COMMAND} -E copy "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitinfo.txt" "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitclone-lastrun.txt"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to copy script-last-run stamp file: '/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/kokkos-populate-gitclone-lastrun.txt'")
endif()
