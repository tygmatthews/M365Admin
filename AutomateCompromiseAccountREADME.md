The PowerShell script automates 8 essential best practices for remediating a compromised Microsoft 365 account, helping you respond quickly and consistently.

Download Script: AutomateCompromisedAccountRemediation.ps1

automate compromised account remediation using powershell

Script Highlights
Automates 8 best practices of compromised user remediation.
Automatically installs required PowerShell modules MS Graph and Exchange Online PowerShell (if not installed already) upon your confirmation.
Export the detailed log file on actions performed and their status (success or failure).
Supports certificate-based authentication (CBA) too.
Microsoft Entra Compromised Account Remediation – Script Execution Steps
Download the script.
Start Windows PowerShell.
Select any of the methods below to execute the script.
                                                                                            
Method 1: Execute the script with an MFA or non-MFA account.

.\AutomateCompromisedAccountRemediation.ps1
                                                                                            
Once connected, you’ll be prompted to enter the User Principal Name(s) of the compromised account(s). You can enter one or multiple users as needed.

Next, the script will prompt you to select the specific remediation actions to perform by entering the corresponding action numbers. Upon selection, the script executes the chosen steps and generates a detailed log file.

In addition, the script creates four optional output files based on the scenario:

Password Log File – Lists users whose passwords were reset, along with the newly generated passwords.
Invalid User Log File – Displays the usernames that were found to be invalid or not present in the tenant.
Errors Log File – Provides the errors generated along with their code and details.
Status File – Captures the last 10 days of activity performed by the compromised account to help assess the extent of potential damage. You can also use the dedicated script to audit compromised user activities for last 180 days.
The sample log file provides the status of all the remediation actions performed. Here’s a sample output given:

automate-compromised-account-remediation-sample-output

Method 2: Execute the script using certificate-based authentication.
To use certificate-based authentication, you must register an app in Entra ID, which helps you connect to Microsoft Graph PowerShell and Exchange Online PowerShell.

.\AutomateCompromisedAccountRemediation.ps1 -TenantId <TenantId> -ClientId <ApplicationId> -CertificateThumbprint <CertThumbPrint> -Organization <DomainName>
                                                                                            
Depending on your needs, you can choose to use a certificate authority (CA) or create a self-signed certificate.

Uncover Full Potential of the Script: Automate Compromised User Remediation
The script includes built-in capabilities and parameters that make the automation process easier to handle and more efficient which include:

Custom compromised account remediation execution 
Enable remediation actions on multiple users 
Execute remediation for multiple compromised accounts via CSV file
                                                                                            
1. Customize Compromised Account Remediation Execution
While all the 8 actions are considered best practices, the remediation steps needed can vary based on the situation or the organization’s policies. That’s why this script offers flexibility of choosing only the necessary actions to perform, instead of executing all steps by default. This could be done by simply enter the corresponding numbers of the actions you wish to run when prompted with ‘Please choose the action to continue:’ Here’s a sample action for you:

Remediate compromised account using PowerShell

Mutiple remediation actions

This allows you to customize the remediation process response based on the severity of the incident, the user’s role, or organizational policies to ensure efficient and controlled remediation.

2. Enable Remediation Actions on Multiple Users
Managing compromised accounts individually can be time-consuming, especially in large environments. This script simplifies remediation actions on one or multiple users at once. This flexibility not only saves time but also ensures consistency across your remediation efforts, making your incident response process both faster and more reliable.

Pass multiple users via UPNs parameter while executing and the script will handle the rest.

.\AutomateCompromisedAccountRemediation.ps1 -UPNs <UserPrincipalName>

automate compromised account remediation on multiple users

3. Execute Remediation for Multiple Compromised Accounts via input CSV
Another way to deal with multiple accounts is to simply import a CSV file containing the list of user principal names, formatted as shown below:

Sample input csv: 
                                                                                            
UserPrincipleName
john@contoso.com
paul@contoso.com
karta@contoso.com                                                                                            

Now, execute the script with the –CSVFilePath param as shown below:

.\AutomateCompromisedAccountRemediation.ps1 -CSVFilePath <CSVFilePath>
Automate remediation with CSV import

This approach allows you to scale your remediation efforts quickly and efficiently across your environment.

While acting quickly during an account compromise is crucial, it’s even wiser to prevent account compromises in the first place. Take proactive steps and implement the right security measures to reduce risk and stay ahead of potential threats.
