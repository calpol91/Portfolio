# These are the commands i would run to view the current delagations on a mailvbox
# Connect-ExchangeOnline

# Specify the mailbox to check
$mailbox = "check.access@cswportol.io"  # Change to the mailbox you want to check

#hash one of the below out to avoid errors

# for a DL 
Get-DistributionGroupMember -Identity $mailbox

# for a mailbox (shared or user)
#Get-MailboxPermission -Identity $mailbox
