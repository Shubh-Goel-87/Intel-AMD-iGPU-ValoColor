Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class SC {
    [DllImport("gdi32.dll")] public static extern bool SetDeviceGammaRamp(IntPtr hDC, ref RAMP lpRamp);
    [DllImport("user32.dll")] public static extern IntPtr GetDC(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint lpdwProcessId);
    [StructLayout(LayoutKind.Sequential)]
    public struct RAMP {
        [MarshalAs(UnmanagedType.ByValArray, SizeConst = 256)] public ushort[] R;
        [MarshalAs(UnmanagedType.ByValArray, SizeConst = 256)] public ushort[] G;
        [MarshalAs(UnmanagedType.ByValArray, SizeConst = 256)] public ushort[] B;
    }
    public static void Set(double c) {
        RAMP r = new RAMP { R = new ushort[256], G = new ushort[256], B = new ushort[256] };
        for (int i = 0; i < 256; i++) {
            double v = ((i / 255.0 - 0.5) * c) + 0.5;
            v = Math.Max(0.0, Math.Min(1.0, v));
            ushort f = (ushort)(v * 65535);
            r.R[i] = f; r.G[i] = f; r.B[i] = f;
        }
        SetDeviceGammaRamp(GetDC(IntPtr.Zero), ref r);
    }
}
"@

Write-Host "Booster Ready Hai! Valorant khulne ka intezar kar raha hoon..." -ForegroundColor Green
$on = $false

while ($true) {
    $hwnd = [SC]::GetForegroundWindow()
    $pidOut = 0
    [void][SC]::GetWindowThreadProcessId($hwnd, [ref]$pidOut)
    $proc = Get-Process -Id $pidOut -ErrorAction SilentlyContinue

    if ($proc -and $proc.ProcessName -eq "VALORANT-Win64-Shipping") {
        if (-not $on) {
            [SC]::Set(1.25)
            $on = $true
            Write-Host "Valorant Active -> Colors Boosted!" -ForegroundColor Cyan
        }
    } else {
        if ($on) {
            [SC]::Set(1.0)
            $on = $false
            Write-Host "Alt-Tab / Closed -> Colors Normal!" -ForegroundColor Yellow
        }
    }
    Start-Sleep -Seconds 2
}
