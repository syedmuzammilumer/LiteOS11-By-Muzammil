# LiteOS11-By-Muzammil
Universal high-performance custom Windows 11 distribution engineered for 2 GB DDR3 RAM and unsupported legacy hardware.
LiteOS 11 — Fast, Modern Windows 11 for Every PC

Engineered by Syed Muzammil Umer (Karachi, Pakistan)
LiteOS 11 is a fast, clean, and modern custom Windows 11 Enterprise LTSC distribution engineered for everyone—whether Microsoft blocked your older computer from running Windows 11, you only have 2 GB of DDR3 RAM, or you have a newer laptop and want faster boot times, lower heat, and a refined desktop interface out of the box.

Why Choose LiteOS 11? (For Everyday Users)

• Runs Smoothly on Older & "Unsupported" PCs: Bypasses Windows 11's strict hardware blocks so older laptops and desktops install and run modern Windows 11 without errors.
• Built for 2 GB DDR3 RAM & Up: Strips heavy background tracking and bloatware so budget 2 GB RAM student and office PCs run responsively with ~19 background processes and 0% idle disk usage.
• Zero Ads, Bloatware, or Background Slowdowns: Removes pre-installed consumer junk, forced background indexing, and telemetry services that slow down standard Windows 10 and 11.
• Sleek, Modern Desktop Interface Out of the Box: Features a centered floating dock taskbar, top Dynamic Island status bar, system-wide dark glass theme, liquid glass lock screen, and instant classic right-click menus—all running natively with under 20 MB of memory overhead.
• Full Everyday Compatibility: Wi-Fi, Bluetooth, audio, printers, browsers, office suites, and games work just like standard Windows.

Technical Architecture (For Developers & Reviewers)

• Offline Hardware Gate Removal: Modified boot.wim and install.wim via NTLite (LabConfig registry injections) to bypass TPM 2.0, Secure Boot, and minimum RAM checks natively during Windows Setup.
• Service & Kernel-Level Resource Optimization (LiteOS_Boost.reg): Disables high-overhead background services (SysMain/Superfetch, WSearch indexing, DiagTrack telemetry, UsoSvc/wuauserv background update loops, GameDVR capture, and Edge startup boost), reducing background process count to ~15–19 processes on a 2 GB RAM test environment.
• Native Process UI Hooks (Windhawk): Injects pre-compiled C++ styling hooks directly into explorer.exe and LockApp.exe as a lightweight Windows service (~15 MB RAM overhead) rather than running heavy third-party overlay shells.
• Automated OEM Provisioning & First-Boot Branding (ShowSplash.cmd): Configures OEMInformation / RegisteredOwner system metadata and displays a self-cleaning welcome banner on initial desktop login.

Performance Benchmarks (2.0 GB RAM Test Environment)


Metric	Standard Windows 11	LiteOS 11 (Custom Build)
Minimum RAM Requirement
	4 GB (Hard Blocked)	2.0 GB DDR3 (Verified)
TPM 2.0 / Secure Boot
	Strictly Enforced	Bypassed Offline
Background Processes (Idle)
	70 – 110+	~15 – 19 Processes
Idle CPU / Disk Usage
	High Spikes on HDD	~4% CPU / 0% Disk
Custom UI RAM Overhead
	N/A	~15 MB (Native Process Hooks)


Repository Contents

• /Configs/LiteOS_Boost.reg — Offline hardware gate bypasses, service reductions, and system optimizations.
• /Configs/Windhawk_Config.reg & /Configs/Windhawk_Service.reg — Pre-configured native UI hook definitions and service parameters.
• /Configs/DarkMode.reg & /Configs/OEM_Brand.reg — Default dark theme and OEM identity configuration.
• /Scripts/ShowSplash.cmd & /Scripts/Banner.cmd — First-boot welcome banner and provisioning scripts.
• /Media/LiteOS11_Test.webm — Live 2.0 GB RAM walkthrough video demonstrating startup branding, Task Manager benchmarks, OEM metadata, and custom UI.

Disclaimer

This repository hosts only original configuration scripts, registry optimizations, and demonstration media. No proprietary Microsoft Windows binaries or copyrighted .iso files are stored in this repository.
