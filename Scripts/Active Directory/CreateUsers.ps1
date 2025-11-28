# this was a script i used to create users in bulk on AD - most of the time this was not required, however during certain parts of the year we could see upwards of 20 users. the script pulls a list of names (stored in the Referance_file.txt) and loops through each one, assigning them basic access and putting them in the correct OU

# Configuration
$userListPath = "C:\Users\callum.ward.adm\Documents\Referance_File.txt"
$emailDomain = "@cswprtfol.io"
$defaultPassword = "Welcome@123$"

# Define business units with their groups and OUs
$businessUnits = @{
    "1" = @{
        Name = "HR"
        OU = "OU=CS-HR-Users,OU=CS-Users,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
            "CN=UK-CSW-CS-HRDrive,OU=CS-Groups,OU=CSW-UK-BSG,OU=BusinessUnits,DC=CSWltd,DC=co,DC=uk",
            "CN=UK-CSW-CS-RECRUITMENT,OU=CS-Groups,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        )
    }
    "2" = @{
        Name = "Finance"
        OU = "OU=CS-Finance-Users,OU=CS-Users,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
        )
    }
    "3" = @{
        Name = "Marketing"
        OU = "OU=CS-Marketing-Users,OU=CS-Users,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
            "CN=UK-CSW-CS-MARKETING,OU=CS-Groups,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        )
    }
    "4" = @{
        Name = "Legal"
        OU = "OU=CS-Legal-Users,OU=CS-Users,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
        )
    }
    "5" = @{
        Name = "BU-1"
        OU = "OU=BU1-OU,OU=BSG-Users,OU=CSW-UK-BSG,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
            "CN=UK-CSW-MD-FullAccess,OU=MedicalDevices-Groups,OU=CSW-MedicalDevices,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        )
    }
    "6" = @{
        Name = "BU-2"
        OU = "OU=BU2-OU,OU=CSW-BU2,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
            "CN=Multiscan Group,OU=AF-Security Groups,OU=CSW-AF,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk",
            "CN=PAI DB Access - Harrrogate Users,OU=AF-Security Groups,OU=CSW-AF,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk",
            "CN=Stop-folder-redirection-Group,OU=AF-Security Groups,OU=CSW-AF,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        )
    }
    "7" = @{
        Name = "BU-3"
        OU = "OU=BU3-OU,OU=CSW-BU3,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
            "CN=UK-CSW-BP-AllUsers,OU=BP-Groups,OU=CSW-BP,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        )
    }
    "8" = @{
        Name = "BU-4"
        OU = "OU=BU4-OU,OU=CSW-BU4,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        Groups = @(
            "CN=UK-CSW-CMT-ZDRIVE,OU=CMT-Groups,OU=CSW-CMT,OU=BusinessUnits,DC=cswportfolio,DC=co,DC=uk"
        )
    }
    #etc - the list was quite extensive! 
}

# Read the user list file
$userList = Get-Content $userListPath

foreach ($line in $userList) {
    # Skip empty lines
    if ([string]::IsNullOrWhiteSpace($line)) { continue }
    
    # Split first and last name (assumes format: "John Doe")
    $names = $line.Trim().Split(' ')
    $firstName = $names[0]
    $lastName = $names[1]
    
    # Generate username and email
    $username = "$($firstName.ToLower()).$($lastName.ToLower())"
    $email = $username + $emailDomain
    
    # Display business unit options for each user
    Write-Host "`n=== Creating user: $firstName $lastName ===" -ForegroundColor Cyan
    Write-Host "Available Business Units:" -ForegroundColor Cyan
    foreach ($key in ($businessUnits.Keys | Sort-Object {[int]$_})) {
        Write-Host "$key. $($businessUnits[$key].Name)" -ForegroundColor Yellow
    }
    
    $selectedUnit = Read-Host "Select business unit for $firstName $lastName (1-15)"
    
    if (-not $businessUnits.ContainsKey($selectedUnit)) {
        Write-Host "Invalid selection. Skipping user $firstName $lastName." -ForegroundColor Red
        continue
    }
    
    $selectedGroups = $businessUnits[$selectedUnit].Groups
    $unitName = $businessUnits[$selectedUnit].Name
    $unitOU = $businessUnits[$selectedUnit].OU
    
    Write-Host "Selected: $unitName" -ForegroundColor Green
    Write-Host "OU: $unitOU" -ForegroundColor Green
    Write-Host "Groups to assign:" -ForegroundColor Green
    $selectedGroups | ForEach-Object { Write-Host "  - $_" -ForegroundColor Yellow }
    
    # Create user parameters
    $userParams = @{
        Name = "$firstName $lastName"
        GivenName = $firstName
        Surname = $lastName
        SamAccountName = $username
        UserPrincipalName = $email
        EmailAddress = $email
        DisplayName = "$firstName $lastName"
        Path = $unitOU
        Department = $unitName
        AccountPassword = (ConvertTo-SecureString $defaultPassword -AsPlainText -Force)
        Enabled = $true
        ChangePasswordAtLogon = $true
    }
    
    try {
        # Create the user
        New-ADUser @userParams
        Write-Host "Created user: $username ($firstName $lastName) - $unitName in OU: $unitOU" -ForegroundColor Green
        
        # Add to selected business unit groups
        foreach ($group in $selectedGroups) {
            try {
                Add-ADGroupMember -Identity $group -Members $username
                Write-Host "  Added to group: $group" -ForegroundColor Yellow
            }
            catch {
                Write-Host "  Failed to add to group: $group - $($_.Exception.Message)" -ForegroundColor Red
            }
        }
    }
    catch {
        Write-Host "Failed to create user: $username - $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "`nBatch user creation completed." -ForegroundColor Cyan