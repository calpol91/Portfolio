# Ri used this script in a project to upgrade our email signature software. the previous software used DL's to apply a signature. we didnt want to initially break the software by removing the DL (backout plan) so opted just to empty the DL's as we could easily reverse by adding users back in. 

# Set the distribution list email or name
$dl = "old.dl@csw.portfol.io"  # Change to your DL

# Get all members of the distribution list
$members = Get-DistributionGroupMember -Identity $dl

foreach ($member in $members) {
    Remove-DistributionGroupMember -Identity $dl -Member $member.PrimarySmtpAddress -Confirm:$false
}

Write-Host "All members removed from $dl."