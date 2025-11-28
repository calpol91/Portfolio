# i used this script to list all users in a distribution list.

$mailbox = "Distribution.List@cswportfol.io"
$txtfile = "C:\Users\callum.ward\OneDrive\Documents\WindowsPowershell\GIT_Scripts\output.txt"

Get-DistributionGroupMember -Identity $mailbox | Select-Object PrimarySmtpAddress | Out-File -FilePath $txtfile