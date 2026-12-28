# Changes in vscp-demo-can4vscp-stm32f103-blinky

Every change that goes into a release is listed here, newest release first.
Add each change under **Unreleased** when it is made. When a release is
tagged, rename **Unreleased** to the version and date, and start a new
**Unreleased** section above it.

## Unreleased

- Docs: link to the documentation at the top of the README
- First version of the firmware: VSCP Level I blinky node on CAN at 125 kbit/s for the STM32F103C8 Blue Pill, built with STM32CubeMX and CMake, with vscp-firmware as a submodule
- Documentation for hardware, firmware, registers and testing
- Host tests of the node logic and a build workflow
- vscp-firmware is fetched with CMake FetchContent (pinned commit and SHA-256) instead of being a git submodule
- vscp-firmware pin moved to 2f100c2b (version 26.11.22), with the regenerated VSCP class and type headers

No release has been tagged yet.
