#include "BootManager.h"

#include <Library/UefiLib.h>

EFI_STATUS
EFIAPI
IhanoipReportFirmware(
  IN EFI_SYSTEM_TABLE *SystemTable
  )
{
  if (SystemTable == NULL || SystemTable->FirmwareVendor == NULL) {
    return EFI_INVALID_PARAMETER;
  }

  Print(L"\r\niHanoip EFI boot environment\r\n");
  Print(L"--------------------------------\r\n");
  Print(L"Project version : %s\r\n", IHANOIP_BOOT_VERSION);
  Print(L"Target device   : %s\r\n", IHANOIP_DEVICE_NAME);
  Print(L"Firmware vendor : %s\r\n", SystemTable->FirmwareVendor);
  Print(L"Firmware rev    : 0x%08x\r\n", SystemTable->FirmwareRevision);
  Print(L"UEFI revision   : %u.%02u\r\n",
        (SystemTable->Hdr.Revision >> 16),
        (SystemTable->Hdr.Revision & 0xffff));

  return EFI_SUCCESS;
}

EFI_STATUS
EFIAPI
UefiMain(
  IN EFI_HANDLE ImageHandle,
  IN EFI_SYSTEM_TABLE *SystemTable
  )
{
  EFI_STATUS Status;

  (VOID)ImageHandle;

  Status = IhanoipReportFirmware(SystemTable);
  if (EFI_ERROR(Status)) {
    Print(L"iHanoip: unable to inspect the UEFI system table: %r\r\n", Status);
    return Status;
  }

  Print(L"\r\n");
  Print(L"Stage 0 complete: EFI application entry point is running.\r\n");
  Print(L"Kernel loading and handoff are not implemented yet.\r\n");

  return EFI_SUCCESS;
}
