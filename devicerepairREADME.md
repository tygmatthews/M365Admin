Run this Powershell Script from affected device 
.\devicerepair
You may need to review your current Existing Scope Policy as by default Windows is set to "Undefined"
Get-ExecutionPolicy -Scope CurrentUser ## Check current policy
IF Undefined
Run command below 
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
You will be able to run the devicerepair script from Elevated PowerShell Session 

Useful for:
- Disk Cleanup
- Scan and removal for corrupt system files
- Restarting services 
- Resetting network drivers and connections
- Flushing DNS Cache  

Example Output:
==========================================
    WINDOWS ERROR FIX TOOL
==========================================

[1/6] Checking System Files...

Beginning system scan.  This process will take some time.

Beginning verification phase of system scan.
Verification 100% complete.

Windows Resource Protection did not find any integrity violations.

[2/6] Repairing Windows Image...

Deployment Image Servicing and Management tool
Version: 10.0.26100.10068

Image Version: 10.0.26300.10251

[==========================100.0%==========================] The restore operation completed successfully.
The operation completed successfully.

[3/6] Scheduling Disk Error Check...
The type of the file system is NTFS.
Cannot lock current drive.

Chkdsk cannot run because the volume is in use by another
process.  Would you like to schedule this volume to be
checked the next time the system restarts? (Y/N)
This volume will be checked the next time the system restarts.

[4/6] Flushing DNS Cache...

Windows IP Configuration

Successfully flushed the DNS Resolver Cache.

[5/6] Resetting Network...

Sucessfully reset the Winsock Catalog.
You must restart the computer in order to complete the reset.


[6/6] Cleaning Temporary Files and Windows Update Cache...

Deleting User Temp files...
Deleting Windows Temp files...
Stopping Windows Update services...
Deleting Windows Update download cache...
Restarting Windows Update services...
WARNING: Waiting for service 'Background Intelligent Transfer Service (bits)' to start...
WARNING: Waiting for service 'Background Intelligent Transfer Service (bits)' to start...

===============================
      Repairs Completed!
      Restart Your Computer.
