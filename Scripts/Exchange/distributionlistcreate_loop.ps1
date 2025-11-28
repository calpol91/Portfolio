# Post migration, we needed several DL's setting up manually. I used this script to automate the initial creation.



import-csv -path "C:\Users\callum.ward\OneDrive\Documents\WindowsPowerShell\GIT_Scripts\new_dls.csv" | ForEach-Object {
    $DLName = $_."NEW_DL_NAME"
    $DLEmail = $_."NEW_EMAIL"
    $DLProxy = $_."OLD_EMAIL"
    # Create the distribution list
    New-DistributionGroup -Name $DLName -PrimarySmtpAddress $DLEmail

    Set-DistributionGroup -Identity $DLEmail -EmailAddresses @{Add=$DLProxy}

    # Output the created distribution list details
    Write-Host "Created distribution list '$DLName' with email $DLEmail"
}