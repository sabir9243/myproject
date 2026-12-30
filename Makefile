build:
	cmake -S . -B out -G Ninja -DCMAKE_TOOLCHAIN_FILE=D:\my-projects\project\cmake\arm-none-eabi-gcc.cmake
	cmake --build out