; Aero.iss - Script do instalador do Aero (Inno Setup 6)
; Compilar:  ISCC.exe Aero.iss   (gera Output\AeroSetup.exe)
; O AppId abaixo e gerado UMA vez e nunca deve mudar: e ele que o Windows
; usa para reconhecer atualizacoes e o desinstalador do mesmo programa.
; A cada versao nova, mude apenas o AppVersion.
; O app e compilado com runtime estatico (/MT no Release|x64), entao o
; instalador NAO precisa do vc_redist do Visual C++.

[Setup]
AppId={{6412ABF8-E9C5-416B-8911-790CB41A4BC3}
AppName=Aero
AppVersion=1.0.0
AppPublisher=Aero
DefaultDirName={autopf}\Aero
DefaultGroupName=Aero
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
MinVersion=10.0
SetupIconFile=Aero\resources\app.ico
UninstallDisplayIcon={app}\Aero.exe
OutputDir=Output
OutputBaseFilename=AeroSetup
Compression=lzma2
SolidCompression=yes

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na area de trabalho"; GroupDescription: "Atalhos:"; Flags: unchecked

[Files]
Source: "Aero.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Aero"; Filename: "{app}\Aero.exe"
Name: "{autodesktop}\Aero"; Filename: "{app}\Aero.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Aero.exe"; Description: "Abrir o Aero"; Flags: nowait postinstall skipifsilent
