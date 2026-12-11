EDK2_PATH ?= $(HOME)/src/edk2
BUILD_TARGET ?= DEBUG
TOOL_CHAIN_TAG ?= GCC5
AARCH64_PREFIX ?= aarch64-linux-gnu-
PLATFORM_DSC := $(CURDIR)/iHanoipPkg.dsc

.PHONY: all build check clean help

all: build

help:
	@printf '%s\n' "iHanoip EFI build targets:" "  make check  - check source/build prerequisites" "  make        - build the AArch64 EFI application" "  make clean  - remove this package's EDK II output"

check:
	@test -f "$(EDK2_PATH)/edksetup.sh" || { echo "EDK2_PATH does not point to an EDK II checkout: $(EDK2_PATH)"; exit 1; }
	@test -f "$(EDK2_PATH)/MdePkg/MdePkg.dec" || { echo "EDK II MdePkg was not found under $(EDK2_PATH)"; exit 1; }
	@test -f "$(EDK2_PATH)/BaseTools/BinWrappers/PosixLike/build" || { echo "EDK II BaseTools are missing; run make -C BaseTools first"; exit 1; }
	@test -f "$(PLATFORM_DSC)" || { echo "Missing platform DSC: $(PLATFORM_DSC)"; exit 1; }
	@command -v make >/dev/null || { echo "GNU make is required"; exit 1; }
	@command -v "$(AARCH64_PREFIX)gcc" >/dev/null || { echo "Missing AArch64 compiler: $(AARCH64_PREFIX)gcc"; exit 1; }
	@echo "Source layout, EDK II package paths, and AArch64 compiler: OK"

build: check
	cd "$(EDK2_PATH)" && . ./edksetup.sh && PACKAGES_PATH="$(CURDIR):$(EDK2_PATH)" GCC5_AARCH64_PREFIX="$(AARCH64_PREFIX)" build -a AARCH64 -t "$(TOOL_CHAIN_TAG)" -b "$(BUILD_TARGET)" -p "$(PLATFORM_DSC)"

clean:
	rm -rf "$(EDK2_PATH)/Build/iHanoip"
