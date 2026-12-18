; Inno Setup script for QHMusic.
; Build: cargo build --release, then
;   iscc installer\QHMusic.iss
; Output: installer\Output\QHMusic-setup-<version>.exe
; ARM64: cargo build --release --target aarch64-pc-windows-msvc, then
;   iscc /DArm64 installer\QHMusic.iss  ->  QHMusic-setup-<version>-arm64.exe

#define AppName "QHMusic"
; A nightly build passes its own: iscc /DAppVersion=0.2.34-nightly.20261110
#ifndef AppVersion
  #define AppVersion "0.4.3"
#endif
#define AppExe "QHMusic.exe"
#ifdef Arm64
  #define Arch "arm64"
  #define Suffix "-arm64"
  #define BinDir "..\target\aarch64-pc-windows-msvc\release"
#else
  #define Arch "x64compatible"
  #define Suffix ""
  #define BinDir "..\target\release"
#endif

[Setup]
AppId={{B2806F91-8E42-4F76-B64A-7B9F352E0CEC}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=Dinh-Ngoc-Quang-Huy
AppPublisherURL=https://github.com/Dinh-Ngoc-Quang-Huy/QHMusic
AppSupportURL=https://github.com/Dinh-Ngoc-Quang-Huy/QHMusic/issues
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
; Per-user install by default (no UAC prompt); the user can pick all-users instead.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed={#Arch}
ArchitecturesInstallIn64BitMode={#Arch}
MinVersion=10.0
OutputBaseFilename=QHMusic-setup-{#AppVersion}{#Suffix}
Compression=lzma2/ultra
SolidCompression=yes
WizardStyle=modern
SetupIconFile=..\assets\icon\icon.ico
UninstallDisplayIcon={app}\{#AppExe}
CloseApplications=yes

#ifdef Arm64
[Messages]
; Setup shows this when the processor isn't allowed, and on ARM64 that only happens on an
; Intel or AMD PC, where the default "doesn't support this version of Windows" misleads (#117).
WindowsVersionNotSupported=This is the QHMusic installer for Windows on ARM PCs, and this PC has an Intel or AMD processor.%n%nDownload QHMusic-setup-{#AppVersion}.exe instead, the one without -arm64 in its name.
#endif

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#BinDir}\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{group}\Uninstall {#AppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Registry]
; qhmusic:// links (jam invites). HKA is HKCU for per-user installs, HKLM for all-users.
; The installed app also re-registers itself under HKCU on launch.
Root: HKA; Subkey: "Software\Classes\qhmusic"; ValueType: string; ValueName: ""; ValueData: "URL:QHMusic Protocol"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\qhmusic"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""
Root: HKA; Subkey: "Software\Classes\qhmusic\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExe}"",0"
Root: HKA; Subkey: "Software\Classes\qhmusic\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExe}"" ""%1"""
; Settings › General › Open when you sign in writes this value; it goes with the app.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: none; ValueName: "QHMusic"; Flags: uninsdeletevalue dontcreatekey

[UninstallDelete]
; Installers downloaded by the in-app updater.
Type: filesandordirs; Name: "{userappdata}\QHMusic\data\updates"
; The app's own Start menu shortcut on an all-users install, for a custom app icon.
Type: files; Name: "{userprograms}\{#AppName}\{#AppName}.lnk"
Type: dirifempty; Name: "{userprograms}\{#AppName}"

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
