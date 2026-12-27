!define APPNAME "YouTube TV"
!define COMPANY "YouTube TV"
!define VERSION "3.1.0"
!define EXENAME "youtube-tv.exe"

Name "${APPNAME}"
OutFile "dist\YouTube TV Setup ${VERSION}-rs.exe"
InstallDir "$LOCALAPPDATA\YouTube TV"
RequestExecutionLevel user
SetCompressor /SOLID lzma

Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles

Section "Install"
  SetShellVarContext current
  nsExec::Exec 'taskkill /F /IM ${EXENAME}'
  Sleep 1000
  SetOutPath "$INSTDIR"
  File "target\release\${EXENAME}"
  File "assets\icon.ico"
  CreateShortCut "$DESKTOP\YouTube TV.lnk" "$INSTDIR\${EXENAME}" "" "$INSTDIR\icon.ico"
  CreateDirectory "$SMPROGRAMS\YouTube TV"
  CreateShortCut "$SMPROGRAMS\YouTube TV\YouTube TV.lnk" "$INSTDIR\${EXENAME}" "" "$INSTDIR\icon.ico"
  CreateShortCut "$SMPROGRAMS\YouTube TV\Uninstall.lnk" "$INSTDIR\uninstall.exe"
  WriteUninstaller "$INSTDIR\uninstall.exe"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\YouTubeTV-RS" "DisplayName" "${APPNAME}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\YouTubeTV-RS" "UninstallString" "$INSTDIR\uninstall.exe"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\YouTubeTV-RS" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\YouTubeTV-RS" "Publisher" "${COMPANY}"
SectionEnd

Section "Uninstall"
  SetShellVarContext current
  nsExec::Exec 'taskkill /F /IM ${EXENAME}'
  Sleep 1000
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "YouTubeTV-RS"
  Delete "$INSTDIR\${EXENAME}"
  Delete "$INSTDIR\icon.ico"
  Delete "$INSTDIR\uninstall.exe"
  Delete "$DESKTOP\YouTube TV.lnk"
  Delete "$SMPROGRAMS\YouTube TV\YouTube TV.lnk"
  Delete "$SMPROGRAMS\YouTube TV\Uninstall.lnk"
  RMDir "$SMPROGRAMS\YouTube TV"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\YouTubeTV-RS"
SectionEnd
