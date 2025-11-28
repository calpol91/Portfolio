# I use this script to quicky grant someone access to another users calendar in exchange e.g an SLT memebers PA. I would usually do this directly in PS (without a script) - However i did create this when i first began learning PS to refer back to and have uploaded it here to demonstrate my use of powershell.


$calendarOwner = "calendar.owner@cswportfol.io"  # Person B - calendar owner
$delegateUser = "calendar.access@cswportol.io"   # Person A - gets editor access

#connect-exchangeonline first

# Grant calendar permissions
Add-MailboxFolderPermission -Identity ($calendarOwner + ":\Calendar") -User $delegateUser -AccessRights Editor

# Confirm the permissions
Get-MailboxFolderPermission -Identity ($calendarOwner + ":\Calendar")