# I use this script to quicky grant someone access to a shared mailbox. I would usually do this directly in PS (without a script) or in exchange for single users - However i did create this when i first began learning PS to refer back to and have uploaded it here to demonstrate my use of powershell.

$mailbox = "shared.mailbox@cswportol.io" #DL address
$users = "mailbox.access@cswportol.io" # set to Get-Content "C:\Users\callum.ward\OneDrive\Documents\WindowsPowershell\GIT_Scripts\Referance_file.txt" for multiple users

foreach ($user in $users) {
    Add-MailboxPermission -Identity $mailbox -User $user -AccessRights FullAccess -InheritanceType All
    Add-RecipientPermission -Identity $mailbox -Trustee $user -AccessRights SendAs
}

#tested, working