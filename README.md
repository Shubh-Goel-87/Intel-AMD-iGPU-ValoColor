# Intel-AMD-iGPU-ValoColor
Free auto-color &amp; contrast booster for Valorant built for inbuilt/integrated graphics laptops (Intel HD, UHD, Iris &amp; AMD Vega) where VibranceGUI doesn't work.
# ValoColor-iGPU — Valorant Auto-Color Booster (For Inbuilt Graphics Laptops)

A lightweight, 100% free tool that automatically boosts color contrast and enemy visibility when you play **Valorant** on laptops with **inbuilt/integrated graphics** (Intel HD 4000, UHD, Iris, AMD Vega) where VibranceGUI does not work.

## ✨ Features
* **Built for Inbuilt Graphics (iGPU):** Works on laptops without a dedicated NVIDIA/AMD graphics card (fixes the *"Failed to determine your Graphic Adapter type"* error).
* **Auto-Detect Valorant:** Automatically boosts screen colors and contrast as soon as `VALORANT-Win64-Shipping.exe` is active.
* **Smart Alt-Tab Reset:** Instantly resets your screen back to normal colors when you Alt+Tab to your desktop or browser, and boosts again when you return to the game.
* **Zero FPS Drop:** Uses native Windows Display Gamma (`SetDeviceGammaRamp`) with near-zero CPU/RAM usage.
* **No Installation Needed:** Runs directly via Windows PowerShell—no third-party drivers or heavy software required.

## 🚀 How to Use
1. Download the ZIP file from the **Releases** section (or click **Code > Download ZIP**) and **Extract** it anywhere on your laptop (e.g., Desktop).
2. Double-click **`Start.bat`**.
3. A console window will open showing: *"Booster Ready Hai! Valorant khulne ka intezar kar raha hoon..."*
4. **Minimize** the console window (do not close it) and launch **Valorant**.
5. When you are done playing, simply close the console window (`X`) to reset your screen back to normal.

## 🎨 Customizing Boost Level (Optional)
* Right-click **`boost.ps1`** and open it with **Notepad**.
* Find the line `[SC]::Set(1.25)`.
* Change `1.25` to a higher value (e.g., `1.35`) for stronger colors, or a lower value (e.g., `1.15`) for a softer effect, then save the file (`Ctrl + S`).

## 🛡️ Is It Safe with Riot Vanguard?
**Yes, 100% safe.** This script does not inject anything into Valorant, modify game files, or read game memory. It only adjusts Windows' built-in display gamma ramp, similar to changing monitor brightness/contrast settings.
