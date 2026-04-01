# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-src"
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-build"
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix"
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/tmp"
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp"
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src"
  "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/Users/asullivan/Stanford/pic_codes/entity_1.4.0_spect3d/build/_deps/kokkos-subbuild/kokkos-populate-prefix/src/kokkos-populate-stamp${cfgdir}") # cfgdir has leading slash
endif()
