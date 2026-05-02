IDE_PATH = $(HOME)/st/stm32cubeide_1.13.2/stm32cubeide
QEMU_PATH = $(HOME)/opt/xPacks/qemu-arm/xpack-qemu-arm-7.2.0-1/bin
PROJECT_DEBUG = $(HOME)/STM32CubeIDE/workspace_1.13.2/gl_starterkit_project2/Debug
ELF = gl_starterkit_project2.elf

ide:
	GDK_BACKEND=x11 $(IDE_PATH) &

qemu:
	PATH=$$PATH:$(QEMU_PATH) LIBGL_ALWAYS_SOFTWARE=1 SDL_RENDER_DRIVER=software \
	qemu-system-gnuarmeclipse --verbose --board STM32F4-Discovery \
	--mcu STM32F407VG --kernel $(PROJECT_DEBUG)/$(ELF)
