; Harmless update-feed probe. Installs nothing, writes no registry and touches no FloCafe files.
; It only appends one record to %LOCALAPPDATA%\FloCafe-QA-Probe\probe-ran.txt and exits 0.
Unicode true
!include FileFunc.nsh
Name "FloCafe QA Probe (not FloCafe)"
OutFile "flocafe-qa-probe.exe"
RequestExecutionLevel user
SilentInstall silent
VIProductVersion 3.14.90.0
VIAddVersionKey ProductName "FloCafe QA Probe - not FloCafe"
VIAddVersionKey FileDescription "QA probe for update-feed tests; installs nothing"
VIAddVersionKey FileVersion "3.14.90-qaprobe"
VIAddVersionKey ProductVersion "3.14.90-qaprobe"
VIAddVersionKey LegalCopyright "QA only"

Section
  SetShellVarContext current
  CreateDirectory "$LOCALAPPDATA\FloCafe-QA-Probe"
  ${GetTime} "" "L" $1 $2 $3 $4 $5 $6 $7
  FileOpen $0 "$LOCALAPPDATA\FloCafe-QA-Probe\probe-ran.txt" a
  FileSeek $0 0 END
  FileWrite $0 "time=$3-$2-$1T$5:$6:$7 (local)$\r$\n"
  FileWrite $0 "exe=$EXEPATH$\r$\n"
  FileWrite $0 "cmdline=$CMDLINE$\r$\n"
  FileWrite $0 "probe=3.14.90-qaprobe$\r$\n---$\r$\n"
  FileClose $0
  SetErrorLevel 0
SectionEnd
