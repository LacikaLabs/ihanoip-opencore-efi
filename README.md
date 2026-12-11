# iHanoip OpenCore / EFI

Experimental ARM64 EFI boot infrastructure for the Motorola Moto G60 (hanoip).

## First milestone

This repository is separate from the iHanoip XNU kernel repository. The first milestone is an EDK II AArch64 EFI application named iHanoipBoot.efi. It verifies that it is running in a UEFI environment and reports basic firmware information.

This is a real EFI application source foundation, but it is NOT yet a complete kernel bootloader and does not boot XNU. Kernel loading and handoff require a defined iHanoip kernel image format, memory-map contract, device-tree handoff, and tested UEFI platform support.

## Planned architecture

- BootManager/: our C EFI application and public header.
- iHanoipPkg.dsc: EDK II platform build description.
- Makefile: reproducible host build entry point.
- Future OpenCore/: pinned upstream OpenCore integration and generated configuration.
- Future Platform/Hanoip/: device-specific UEFI integration, added only when source and licensing are verified.

OpenCore is an upstream boot manager, not UEFI firmware. We will integrate upstream components rather than claim that our own C application is OpenCore.

## Build requirements

- Linux or WSL2
- EDK II checkout including MdePkg and BaseTools
- A working AArch64 GCC toolchain supported by EDK II

Set EDK2_PATH to your EDK II checkout, then run:

    make check
    make

The EFI application is produced under EDK II's Build/iHanoip output tree. Exact output subdirectories depend on the EDK II build configuration.

## Safety and status

- Build and test on the host first.
- No flashing, partition writes, boot-chain changes, or device-side modifications are part of the current workflow.
- Do not commit proprietary phone firmware, calibration data, Apple firmware, IPSW files, keys, or certificates.
- A successful host build proves only that the EFI application compiles; it does not prove that Moto G60 firmware can launch it or that XNU can boot.
- Device boot testing must wait until the platform port and recovery plan are independently reviewed.

Project-specific code is MIT-licensed unless a file or third-party notice says otherwise.
