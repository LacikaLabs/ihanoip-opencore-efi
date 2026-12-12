[Defines]
  PLATFORM_NAME                  = iHanoip
  PLATFORM_GUID                  = 9D0C8D7B-4A4D-4F0C-9C3A-7B7B6D7A2701
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION               = 0x0001001B
  OUTPUT_DIRECTORY                = Build/iHanoip
  SUPPORTED_ARCHITECTURES         = AARCH64
  BUILD_TARGETS                   = DEBUG|RELEASE
  SKUID_IDENTIFIER                = DEFAULT

[Packages]
  MdePkg/MdePkg.dec
  iHanoipPkg.dec

[LibraryClasses]
  DebugLib|MdePkg/Library/BaseDebugLibNull/BaseDebugLibNull.inf
  UefiApplicationEntryPoint|MdePkg/Library/UefiApplicationEntryPoint/UefiApplicationEntryPoint.inf
  UefiLib|MdePkg/Library/UefiLib/UefiLib.inf
  UefiBootServicesTableLib|MdePkg/Library/UefiBootServicesTableLib/UefiBootServicesTableLib.inf

[Components]
  BootManager/BootManager.inf
