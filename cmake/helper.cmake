# Define a helper function to generate flashable binaries and print size
function(firmware_generate_artifacts TARGET_NAME)
    set(ELF_FILE $<TARGET_FILE:${TARGET_NAME}>)
    set(BIN_FILE ${CMAKE_CURRENT_BINARY_DIR}/${TARGET_NAME}.bin)
    set(HEX_FILE ${CMAKE_CURRENT_BINARY_DIR}/${TARGET_NAME}.hex)

    add_custom_command(TARGET ${TARGET_NAME} POST_BUILD
        # Generate raw binary (.bin)
        COMMAND ${CMAKE_OBJCOPY} -O binary ${ELF_FILE} ${BIN_FILE}
        # Generate Intel HEX (.hex)
        COMMAND ${CMAKE_OBJCOPY} -O ihex ${ELF_FILE} ${HEX_FILE}
        # Print Flash and RAM usage
        COMMAND ${CMAKE_SIZE} --format=berkeley ${ELF_FILE}
        COMMENT "Generating .bin/.hex artifacts and checking size for ${TARGET_NAME}"
    )
endfunction()


# Define a helper function to add a source file to the library in the current directory
function(add_source SOURCE_FILE)
    # Turn the folder path into a safe target name (e.g., "drivers_gpio" or just "drivers")
    file(RELATIVE_PATH REL_DIR ${CMAKE_SOURCE_DIR} ${CMAKE_CURRENT_SOURCE_DIR})
    string(REPLACE "/" "_" LIB_NAME "${REL_DIR}")

    # Create the library automatically on the first add_source() call in this folder
    if(NOT TARGET ${LIB_NAME})
        add_library(${LIB_NAME} INTERFACE)
        target_include_directories(${LIB_NAME} INTERFACE ${CMAKE_CURRENT_SOURCE_DIR})
    endif()

    # Append the source file to that library
    target_sources(${LIB_NAME} INTERFACE
        ${CMAKE_CURRENT_SOURCE_DIR}/${SOURCE_FILE}
    )
endfunction()

  