Language Setup for Windows
==========================

Designed for Windows 11; not fully tested.
In PowerShell, download and run:

    powershell -ExecutionPolicy Bypass -File lang.ps1

Confirm settings with:

    Get-InstalledLanguage
    #   LXP   = local experience pack: doesn't change system stuff.
    #   LpCab = full OS language support; this is what we want.
    Get-SystemPreferredUILanguage     # en-US
    Get-WinUILanguageOverride         # en-US
    Get-WinSystemLocale               # ja-JP, deliberately

The `WinSystemLocale` setting is so that non-locale-aware programs use
the Shift-JIS code page.
