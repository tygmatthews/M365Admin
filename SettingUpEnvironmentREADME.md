1. POWERSHELL AND MODULE SETUP
-----------------------------
1.1 Find/install current PowerShell using winget (Windows terminal).
winget search --id Microsoft.PowerShell
winget install --id Microsoft.PowerShell --source winget

1.2 Check whether SharePoint Online module is installed.
Get-Module -Name Microsoft.Online.SharePoint.PowerShell -ListAvailable | Select-Object Name, Version

1.3 Install/update SharePoint Online module.
Install-Module -Name Microsoft.Online.SharePoint.PowerShell
Update-Module -Name Microsoft.Online.SharePoint.PowerShell

1.4 Import SharePoint Online module in PowerShell 7 using compatibility mode.
Import-Module Microsoft.Online.SharePoint.PowerShell -UseWindowsPowerShell
Note: Do not use -UseWindowsPowerShell in Windows PowerShell 5.1.

1.5 Install/update PnP.PowerShell for the current user.
Install-Module PnP.PowerShell -Scope CurrentUser
Update-Module PnP.PowerShell -Scope CurrentUser
Note: PnP.PowerShell authentication may require your own Entra app/client ID; verify tenant requirements.


2. SHAREPOINT ONLINE AND PNP
---------------------------
2.1 Connect to the tenant SharePoint Online admin endpoint.
Connect-SPOService -Url https://yourtenant-admin.sharepoint.com

2.2 Connect to a specific site using PnP interactive sign-in.
Connect-PnPOnline `
  -Url https://contosolawyers1.sharepoint.com/sites/CompanyData `
  -Interactive

2.3 [CAUTION] Rename a SharePoint folder in the connected site.
Rename-PnPFolder `
  -Folder "Documents/Archived Documents" `
  -TargetFolderName "GDRIVE"

2.4 [CAUTION] Grant a user site collection admin rights on a OneDrive site.
Set-SPOUser -Site https://yourtenant-my.sharepoint.com/personal/jane_contoso_com -LoginName john@contoso.com -IsSiteCollectionAdmin $true


3. MICROSOFT GRAPH POWERSHELL
-----------------------------
Use case: Microsoft 365 and Entra ID administration, SharePoint/OneDrive reporting and Graph API troubleshooting. Graph complements rather than replaces SPO and PnP.
Note: Replace tenant IDs, site IDs and drive IDs before running. Examples are read-only except module installation/update. Scopes may require admin consent. Prefer PowerShell 7.

3.1 Check installed Microsoft Graph modules and versions.
Get-Module Microsoft.Graph* -ListAvailable | Select-Object Name,Version

3.2 Install the complete Microsoft Graph SDK for current user.
Install-Module Microsoft.Graph -Scope CurrentUser -Repository PSGallery

3.3 Update Microsoft Graph SDK.
Update-Module Microsoft.Graph

3.4 Import Graph SDK (usually imported automatically).
Import-Module Microsoft.Graph

3.5 Connect with read permissions for users and sites.
Connect-MgGraph -Scopes 'User.Read.All','Sites.Read.All'

3.6 Connect to a specific client tenant (recommended for MSP work).
Connect-MgGraph -TenantId 'YOUR-TENANT-ID' -Scopes 'User.Read.All','Sites.Read.All'

3.7 Verify connected account, tenant, permissions and authentication type.
Get-MgContext | Format-List Account,TenantId,Scopes,AuthType

3.8 Disconnect when finished or switching clients.
Disconnect-MgGraph
