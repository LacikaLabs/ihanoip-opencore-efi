EDK2_PATH ?= $(HOME)/src/edk2
BUILD_TARGET ?= DEBUG
TOOL_CHAIN_TAG ?= GCC5
PLATFORM_DSC := $(CURDIR)/iHanoipPkg.dsc

.PHONY: all build check clean help

all: build

help:
	@printf '%s\n' "iHanoip EFI build targets:" "  make check  - check source/build prerequisites" "  make        - build the AArch64 EFI application" "  make clean  - remove this package's EDK II output"

check:
	@test -f "$(EDK2_PATH)/edksetup.sh" || { echo "EDK2_PATH does not point to an EDK II checkout: $(EDK2_PATH)"; exit 1; }
	@test -f "$(EDK2_PATH)/MdePkg/MdePkg.dec" || { echo "EDK II MdePkg was not found under $(EDK2_PATH)"; exit 1; }
	@test -f "$(PLATFORM_DSC)" || { echo "Missing platform DSC: $(PLATFORM_DSC)"; exit 1; }
	@command -v make >/dev/null || { echo "GNU make is required"; exit 1; }
	@echo "Source layout and EDK II package paths: OK"

build: check
	cd "$(EDK2_PATH)" && . ./edksetup.sh && PACKAGES_PATH="$(CURDIR):$(EDK2_PATH)" build -a AARCH64 -t "$(TOOL_CHAIN_TAG)" -b "$(BUILD_TARGET)" -p "$(PLATFORM_DSC)"

clean:
	rm -rf "$(EDK2_PATH)/Build/iHanoip"
