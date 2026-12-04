# Applies PATCH_FILE to the git checkout in the working directory, unless it is already applied.
#
# FetchContent runs its PATCH_COMMAND again whenever the dependency is re-populated or the build is
# reconfigured. A plain "git apply" would then fail on the already patched sources, so the reverse
# check below turns a repeated run into a no-op.
#
# Usage: cmake -DPATCH_FILE=<absolute path> -P ApplyPatchOnce.cmake

if(NOT PATCH_FILE)
  message(FATAL_ERROR "ApplyPatchOnce: PATCH_FILE is not set")
endif()

find_package(Git REQUIRED)

execute_process(
  COMMAND "${GIT_EXECUTABLE}" apply --ignore-whitespace --reverse --check "${PATCH_FILE}"
  RESULT_VARIABLE is_reverse_applicable
  OUTPUT_QUIET ERROR_QUIET)

if(is_reverse_applicable EQUAL 0)
  message(STATUS "Patch already applied: ${PATCH_FILE}")
  return()
endif()

execute_process(COMMAND "${GIT_EXECUTABLE}" apply --ignore-whitespace "${PATCH_FILE}"
                RESULT_VARIABLE apply_result)

if(NOT apply_result EQUAL 0)
  message(FATAL_ERROR "Failed to apply patch: ${PATCH_FILE}")
endif()

message(STATUS "Applied patch: ${PATCH_FILE}")
