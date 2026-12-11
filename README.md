# flocafe3-update-public-qa

QA-only test feed for update-provider compatibility checks.

- Contains no FloCafe source code and no FloCafe installer.
- Releases hold only `flocafe-qa-probe.exe`, a tiny program that installs nothing: it appends one line to
  `%LOCALAPPDATA%\FloCafe-QA-Probe\probe-ran.txt` and exits.
- Do not use this repository as an update feed for any shop.
