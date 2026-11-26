# vscp-firmware, fetched when the project is configured. Used by the
# firmware (firmware/CMakeLists.txt) and the host tests (tests/CMakeLists.txt).
# Sets VSCP_FIRMWARE_SRC to its src directory.
#
# Use -DFETCHCONTENT_SOURCE_DIR_VSCP_FIRMWARE=<path> for a local checkout.
# To move to another version, change the commit in the URL and the hash
# (sha256sum of the downloaded tar.gz).
include(FetchContent)

FetchContent_Declare(
  vscp_firmware
  URL https://codeload.github.com/grodansparadis/vscp-firmware/tar.gz/e5cdf450a3c21d7bca41cd68758c61b8838af972
  URL_HASH SHA256=9ef790be6326a4f2b9ddd4043fb1460f77defea99ff8c4e8d862b8f2f39c25fe
  SOURCE_SUBDIR __sources_only__ # Sources only, its own CMakeLists.txt is not used
  DOWNLOAD_EXTRACT_TIMESTAMP TRUE)

FetchContent_MakeAvailable(vscp_firmware)

set(VSCP_FIRMWARE_SRC ${vscp_firmware_SOURCE_DIR}/src)
