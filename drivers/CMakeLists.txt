add_source(gpio.c)

# PUBLIC means both 'drivers' and anything linking to 'drivers' can see this folder
target_include_directories(drivers INTERFACE
    ${CMAKE_CURRENT_SOURCE_DIR}
)