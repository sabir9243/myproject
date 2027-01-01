cmake_minimum_required(VERSION 3.21)

# 1. Project definition (must come after toolchain file is loaded via CLI)
project(FW LANGUAGES C ASM)

# 2. Include custom helper functions
include(cmake/helper.cmake)

# 3. Create CMake variables for MCU flags and linker script
set(CPU_FLAGS -mcpu=cortex-m33 
              -mthumb 
            )

set(LINKER_SCRIPT "${CMAKE_CURRENT_SOURCE_DIR}/startup/linkerscript.ld")

# Apply compiler & linker flags globally to all targets in this project
add_compile_options(
    ${CPU_FLAGS}
    -Wall -Wextra -Og -g3
    -ffunction-sections -fdata-sections
)

add_link_options(
    ${CPU_FLAGS}
    -T${LINKER_SCRIPT}
    -Wl,--gc-sections
    -Wl,-Map=${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}.map
    --specs=nosys.specs
    -O2 
    -ffreestanding
    -nostdlib
)

# 4. Add subdirectories (executes drivers/CMakeLists.txt)
add_subdirectory(drivers)

# 5. Define the main firmware executable (.elf)
add_executable(${PROJECT_NAME}.elf
    startup/main.c
    startup/startup.c
)

# 6. Link the driver library to the main firmware executable
target_link_libraries(${PROJECT_NAME}.elf PRIVATE
    drivers
)

# 7. Call our custom helper function to create .bin/.hex and print size
firmware_generate_artifacts(${PROJECT_NAME}.elf)
