# Reload the pointer set after the registry was written.
# Writing HKCU\Control Panel\Cursors alone does not take effect: the shell
# caches the cursor set, and SystemParametersInfo(SPI_SETCURSORS) is what
# makes it re-read. fWinIni must be 0.
# (VBScript has no Declare statement, so the old refresh.vbs could never run.)
$src = @"
using System;
using System.Runtime.InteropServices;
public static class NativeCursors {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
}
"@
try {
    if (-not ("NativeCursors" -as [type])) { Add-Type -TypeDefinition $src }
    if (-not [NativeCursors]::SystemParametersInfo(0x57, 0, [IntPtr]::Zero, 0)) { exit 1 }
} catch { exit 2 }
exit 0
