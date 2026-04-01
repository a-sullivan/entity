// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// SPDX-FileCopyrightText: Copyright Contributors to the Kokkos project

#include "Kokkos_Version_Info.hpp"

namespace Kokkos {
namespace Impl {

std::string GIT_BRANCH       = R"branch(HEAD)branch";
std::string GIT_COMMIT_HASH  = "297e18250";
std::string GIT_CLEAN_STATUS = "CLEAN";
std::string GIT_COMMIT_DESCRIPTION =
    R"message([5.0.1] Update changelog and readme for 5.0.1 (#8774))message";
std::string GIT_COMMIT_DATE = "2026-01-05T11:22:11-07:00";

}  // namespace Impl

}  // namespace Kokkos
