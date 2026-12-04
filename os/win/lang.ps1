#Requires -RunAsAdministrator
# All Windows UI to en-US; system locale (non-Unicode code page) deliberately left as ja-JP.
$ErrorActionPreference = 'Stop'
$lang = 'en-US'

# Full language pack (lp.cab + LXP + features) via Windows Update; can take several minutes.
# No -CopyToSettings: it also changes the system locale.
Install-Language $lang

# System UI language: welcome screen, system/service accounts.
Set-SystemPreferredUILanguage $lang

# Current user: display language, and $lang first in the language list (others, e.g. ja-JP IME, kept after it).
Set-WinUILanguageOverride -Language $lang
$ll = Get-WinUserLanguageList
$en = @($ll | ? LanguageTag -eq $lang)
if (-not $en) { $en = @(New-WinUserLanguageList $lang) }
$xs = $en + @($ll | ? LanguageTag -ne $lang)
$ll.Clear()
$xs | % { $ll.Add($_) }
Set-WinUserLanguageList $ll -Force

# Welcome screen/system accounts and new users get this user's display language,
# input languages, regional format and location.
Copy-UserInternationalSettingsToSystem -WelcomeScreen $true -NewUser $true

# Start a Store update scan so built-in apps pick up English resources.
Get-CimInstance -Namespace root/cimv2/mdm/dmmap -ClassName MDM_EnterpriseModernAppManagement_AppManagement01 |
    Invoke-CimMethod -MethodName UpdateScanMethod

# Boot manager and this OS's boot loader; via cmd so PowerShell doesn't parse the braces.
cmd /c 'bcdedit /set {bootmgr} locale en-US'
cmd /c 'bcdedit /set {current} locale en-US'

Restart-Computer -Confirm    # prompt gives you time to read any bcdedit errors first
