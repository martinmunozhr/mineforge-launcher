!include "MUI2.nsh"
Unicode true

; BUILD_DIR can be passed on the command line: makensis /DBUILD_DIR=C:\build pollymc_installer.nsi
!ifndef BUILD_DIR
    !define BUILD_DIR "C:\pollymc_build"
!endif
; VERSION is passed by CI; keep a fallback for local builds
!ifndef VERSION
    !define VERSION "9.0.0"
!endif

Name "MineForge Launcher"
OutFile "MineForge-Launcher-9.0.0-Setup.exe"
InstallDir "$PROGRAMFILES64\MineForge Launcher"
RequestExecutionLevel admin

; A locked file must not be skippable: "Ignore" used to leave a half-old, half-new install.
AllowSkipFiles off

Var IsUpgrade

Function .onInit
    StrCpy $IsUpgrade 0
    ReadRegStr $0 HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "UninstallString"
    StrCmp $0 "" done

    ; Old installation found - ask to upgrade
    MessageBox MB_YESNO "MineForge Launcher ya está instalado. ¿Querés actualizarlo?$\n$\nTu configuración y tus instancias se conservan." IDYES upgrade
    Abort

    upgrade:
        StrCpy $IsUpgrade 1
        ; Upgrade where it is actually installed (custom $INSTDIR is remembered in the registry)
        ReadRegStr $0 HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "InstallLocation"
        StrCmp $0 "" done
        StrCpy $INSTDIR $0
    done:
FunctionEnd

; Runs from the install section (not .onInit), so cancelling the installer never deletes anything.
Function CleanOldInstall
    ; Stop everything that can hold files in the install folder. No /T: the installer itself is a
    ; child of the updater that started it. Each nsExec call pushes exit code + output.
    nsExec::ExecToStack 'taskkill /F /IM pollymc.exe'
    Pop $0
    Pop $0
    nsExec::ExecToStack 'taskkill /F /IM pollymc_updater.exe'
    Pop $0
    Pop $0
    nsExec::ExecToStack 'taskkill /F /IM pollymc_filelink.exe'
    Pop $0
    Pop $0

    ; Never wipe a portable install or any other folder holding user data
    IfFileExists "$INSTDIR\portable.txt" cleaned
    IfFileExists "$INSTDIR\UserData\*.*" cleaned
    IfFileExists "$INSTDIR\instances\*.*" cleaned

    ; Killed processes release their file handles a moment later: retry for up to ~15 s
    StrCpy $1 0
    wipe:
        RMDir /r "$INSTDIR"
        IfFileExists "$INSTDIR\*.exe" 0 cleaned
        IntOp $1 $1 + 1
        IntCmp $1 15 cleaned 0 cleaned
        Sleep 1000
        Goto wipe
    cleaned:
FunctionEnd

!define MUI_ICON "program_info\pollymc.ico"
!define MUI_UNICON "program_info\pollymc.ico"

!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\pollymc.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Abrir MineForge Launcher"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"

Section "Install"
    StrCmp $IsUpgrade 1 0 +2
        Call CleanOldInstall
    SetOutPath "$INSTDIR"
    File /r "${BUILD_DIR}\*.*"

    CreateDirectory "$SMPROGRAMS\MineForge Launcher"
    CreateShortcut "$SMPROGRAMS\MineForge Launcher\MineForge Launcher.lnk" "$INSTDIR\pollymc.exe"
    CreateShortcut "$SMPROGRAMS\MineForge Launcher\Uninstall.lnk" "$INSTDIR\uninstall.exe"
    IfSilent skip_shortcut
    MessageBox MB_YESNO "¿Crear un acceso directo de MineForge Launcher en el escritorio?" IDNO skip_shortcut
    CreateShortcut "$DESKTOP\MineForge Launcher.lnk" "$INSTDIR\pollymc.exe"
    skip_shortcut:

    WriteUninstaller "$INSTDIR\uninstall.exe"

    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "DisplayName" "MineForge Launcher"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "UninstallString" "$\"$INSTDIR\uninstall.exe$\""
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "InstallLocation" "$INSTDIR"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "DisplayVersion" "${VERSION}"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "Publisher" "MineForge Launcher (basado en PollyMC Continued)"
    WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "NoModify" 1
    WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher" "NoRepair" 1
SectionEnd

Section "Uninstall"
    RMDir /r "$INSTDIR"
    Delete "$DESKTOP\MineForge Launcher.lnk"
    RMDir /r "$SMPROGRAMS\MineForge Launcher"
    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MineForge Launcher"
SectionEnd
