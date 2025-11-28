# Add an email alias to a distribution list - self explanatory

# Set the distribution list and new alias
$distributionList = "distribution.list@cswportol.io"
$newAlias = "new.alias@cswportol.io"

# Add the alias to the distribution list
Set-DistributionGroup -Identity $distributionList -EmailAddresses @{Add=$newAlias}

Write-Host "Added alias '$newAlias' to distribution list '$distributionList'."