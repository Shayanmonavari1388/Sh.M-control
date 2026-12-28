; Sh.M Control — Inno Setup script (professional Windows installer)
; ------------------------------------------------------------------
; Build steps (on Windows):
;   1) Build the app exe with PyInstaller:
;        py -3 -m pip install pyinstaller
;        py -3 -m PyInstaller installer\control.spec
;      -> produces dist\ShMControl.exe (GUI, no console window)
;   2) Install Inno Setup 6 from https://jrsoftware.org/isinfo.php
;   3) Open this file in Inno Setup Compiler and press Compile (F9),
;      or run:  "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer\control.iss
;      -> produces dist\ShM-Control-Setup.exe
;
; The installer is per-user by default (no admin rights needed) and
; installs into %LOCALAPPDATA%\Programs\ShM-Control. Users can switch
; to an all-users install (Program Files) from the setup wizard.
; The app itself asks for administrator rights at run time for the
; system/network features that need them.

#define MyAppName "Sh.M Control"
#define MyAppVersion "1.2.1"
#define MyAppPublisher "Shayan Monavari (Sh.M)"
#define MyAppURL "https://shm.shayanmonavari.ir"
#define MyAppSiteURL "https://shayanmonavari.ir"
#define MyAppRepoURL "https://github.com/Shayanmonavari1388/Sh.M-control"
#define MyAppExeName "ShMControl.exe"

[Setup]
AppId={{30682122-C8B8-4FCA-A232-6E386C71C86A}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppSiteURL}
AppUpdatesURL={#MyAppRepoURL}/releases
AppCopyright=Copyright (C) 2026 Shayan Monavari (Sh.M)
DefaultDirName={autopf}\ShM-Control
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=..\dist
OutputBaseFilename=ShM-Control-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayName={#MyAppName}
SetupIconFile=..\resources\icons\app_icon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
; License agreement (user must accept) + welcome/info page, FA/EN.
LicenseFile=LICENSE-FA-EN.txt
InfoBeforeFile=INFO-FA-EN.txt
VersionInfoVersion={#MyAppVersion}.0
VersionInfoCompany={#MyAppPublisher}
VersionInfoDescription={#MyAppName} Setup
VersionInfoCopyright=Copyright (C) 2026 Shayan Monavari (Sh.M)

[Languages]
; English is built in. Persian: download Farsi.isl from
; https://jrsoftware.org/files/istrans/ and put it next to this script,
; then uncomment the next line.
Name: "english"; MessagesFile: "compiler:Default.isl"
; Name: "farsi"; MessagesFile: "Farsi.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "LICENSE-FA-EN.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "INFO-FA-EN.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; AppUserModelID: "ShM.Control"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\{#MyAppExeName}"; AppUserModelID: "ShM.Control"; Tasks: desktopicon
Name: "{group}\Sh.M Website"; Filename: "{#MyAppURL}"
Name: "{group}\Shayan Monavari"; Filename: "{#MyAppSiteURL}"

[Run]
Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; Description: "Launch Sh.M Control / اجرای برنامه"; Flags: postinstall skipifsilent nowait
Filename: "{#MyAppURL}"; Description: "Open the Sh.M website (shm.shayanmonavari.ir) / باز کردن سایت Sh.M"; Flags: postinstall skipifsilent nowait shellexec unchecked
Filename: "{#MyAppSiteURL}"; Description: "Open shayanmonavari.ir / باز کردن سایت شخصی"; Flags: postinstall skipifsilent nowait shellexec unchecked

[UninstallDelete]
; Keep the user's data (%APPDATA%\ShMControl) untouched on uninstall.
Type: files; Name: "{app}\run_log.txt"
