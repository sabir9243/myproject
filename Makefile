all:
	# 1. Configure the project using Ninja and your ARM toolchain file
	cmake -S . -B out -G Ninja -DCMAKE_TOOLCHAIN_FILE=D:\my-projects\project\cmake\arm-none-eabi-gcc.cmake

	# 2. Compile the firmware and run post-build helpers
	cmake --build out
