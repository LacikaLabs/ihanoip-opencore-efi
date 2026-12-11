#ifndef IHANOIP_BOOT_MANAGER_H
#define IHANOIP_BOOT_MANAGER_H

#include <Uefi.h>

#define IHANOIP_BOOT_VERSION L"0.1"
#define IHANOIP_DEVICE_NAME  L"Motorola Moto G60 (hanoip)"

EFI_STATUS
EFIAPI
IhanoipReportFirmware(
  IN EFI_SYSTEM_TABLE *SystemTable
  );

#endif
