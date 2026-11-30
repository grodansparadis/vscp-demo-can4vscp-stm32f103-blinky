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
  URL https://codeload.github.com/grodansparadis/vscp-firmware/tar.gz/2f100c2b75420d8d949546f2152eb15c4672c7da
  URL_HASH SHA256=30ff0852b10a106af5b8f255608b0e1d58395e88978c0e46cdb10005f2c3c95d
  SOURCE_SUBDIR __sources_only__ # Sources only, its own CMakeLists.txt is not used
  DOWNLOAD_EXTRACT_TIMESTAMP TRUE)

FetchContent_MakeAvailable(vscp_firmware)

set(VSCP_FIRMWARE_SRC ${vscp_firmware_SOURCE_DIR}/src)
