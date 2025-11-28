# Post migration, we needed several mailboxes's setting up manually. I used this script to automate the initial creation.



Import-csv -Path "C:\Users\callum.ward\OneDrive\Documents\WindowsPowerShell\GIT_Scripts\create_emails.csv" | ForEach-Object {
    $displayName = $_."Mailbox Name"
    $DestinationEmail = $_."Destination Email"

    # Create the mailbox
    New-Mailbox -Shared -Name "$displayName"  -PrimarySmtpAddress "$DestinationEmail"

    # Output the created mailbox details
    Write-Host "Created mailbox for $FirstName $Surname with email uk_archive.$DestinationEmail"
}