# #I had a small project with marketing, where they wanted to know how much email storage we were using. i created this script to assist me with getting this information. i used a DL that i knew all users of the company were in to retrive a list, and write-output the total. 


# Set the group name
$groupName = "User.DL@cswportol.io"

# Connect to Exchange Online
#Connect-ExchangeOnline

# Get all members of the group
try {
    $members = Get-DistributionGroupMember -Identity $groupName
    Write-Host "Found $($members.Count) members in group '$groupName'" -ForegroundColor Green
}
catch {
    Write-Host "Error getting group members: $_" -ForegroundColor Red
    exit
}

# Initialize total storage counter (in bytes)
$totalStorageBytes = 0
$processedMembers = 0

Write-Host "Processing mailbox storage statistics..." -ForegroundColor Yellow

foreach ($member in $members) {
    $email = $member.PrimarySmtpAddress.ToString()
    Write-Host "Processing: $email" -ForegroundColor Gray

    try {
        $stats = Get-MailboxStatistics -Identity $email

        # Convert storage size - handle different formats
        $sizeString = $stats.TotalItemSize.ToString()
        
        # Try to match pattern with commas: (1,234,567 bytes)
        if ($sizeString -match "\(([0-9,]+) bytes\)") {
            $bytesString = $matches[1] -replace ",", ""  # Remove commas
            $bytes = [int64]$bytesString
            $totalStorageBytes += $bytes
            
            # Convert to GB for display
            $memberStorageGB = [math]::Round($bytes / 1GB, 2)
            Write-Host "  Storage: $memberStorageGB GB" -ForegroundColor Green
        }
        # Alternative: try to get bytes directly from the TotalItemSize property
        elseif ($stats.TotalItemSize.Value) {
            $bytes = $stats.TotalItemSize.Value.ToBytes()
            $totalStorageBytes += $bytes
            
            # Convert to GB for display
            $memberStorageGB = [math]::Round($bytes / 1GB, 2)
            Write-Host "  Storage: $memberStorageGB GB" -ForegroundColor Green
        }
        else {
            Write-Host "  Could not parse storage size: $sizeString" -ForegroundColor Yellow
        }
        
        $processedMembers++
    }
    catch {
        Write-Host "  Error processing $email : $_" -ForegroundColor Red
    }
    
    # Add small delay to avoid throttling
    Start-Sleep -Milliseconds 100
}

# Convert bytes to GB (1 GB = 1,073,741,824 bytes)
$totalStorageGB = [math]::Round($totalStorageBytes / 1GB, 2)

# Output results
Write-Host "`n=== STORAGE SUMMARY ===" -ForegroundColor Cyan
Write-Host "Group: $groupName" -ForegroundColor White
Write-Host "Members Processed: $processedMembers of $($members.Count)" -ForegroundColor White
Write-Host "Total Storage: $totalStorageGB GB" -ForegroundColor Green
Write-Host "Total Storage: $([math]::Round($totalStorageBytes / 1MB, 2)) MB" -ForegroundColor Green

# Disconnect
Disconnect-ExchangeOnline -Confirm:$false
