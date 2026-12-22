#!/bin/sh
# SPDX-License-Identifier: MIT
set -eu
cd -- "$(dirname -- "$0")"
echo "Close the game before uninstalling DLSS for GTX."
rm -f -- "dxgi.dll" "OptiScaler.ini" "plugins/OptiPatcher.asi" "licenses/OptiScaler-GPL-3.0.txt" "licenses/OptiPatcher-MIT.txt" "licenses/Source.txt" "licenses/DLSS-for-GTX-MIT.txt"
rm -f -- "Uninstall.bat"
rmdir plugins 2>/dev/null || true
rmdir licenses 2>/dev/null || true
echo "DLSS for GTX files removed. Remove the dxgi Wine override and restore any backups."
rm -f -- "Uninstall.sh"
