#I had a small project with marketing, where they wanted to know how many emails we were sending over various time frames. i created this script to assist me with getting this information. i used a DL that i knew all users of the company were in to retrive a list, set a timeframe, and also set a sleep timer. 


# Set parameters
$groupName = "All.user.dl@cswportfol.io"  # Replace with actual group name
$days = 7  # Number of days to look back
$startDate = (Get-Date).AddDays(-$days)
$endDate = Get-Date

# Connect to Exchange Online
#Connect-ExchangeOnline

# Get members of the group
try {
    $members = Get-DistributionGroupMember -Identity $groupName
    Write-Host "Found $($members.Count) members in group '$groupName'" -ForegroundColor Green
}
catch {
    Write-Host "Error getting group members: $_" -ForegroundColor Red
    exit
}

# Initialize counters
$totalSent = 0
$processedMembers = 0

Write-Host "Checking email activity from $($startDate.ToString('yyyy-MM-dd')) to $($endDate.ToString('yyyy-MM-dd'))" -ForegroundColor Yellow

foreach ($member in $members) {
    $email = $member.PrimarySmtpAddress.ToString()
    Write-Host "Processing: $email" -ForegroundColor Gray

    try {
        # Get message trace for this user
        $traceResults = Get-MessageTraceV2 -SenderAddress $email -StartDate $startDate -EndDate $endDate -ResultSize 5000
        $sentCount = ($traceResults | Measure-Object).Count
        
        if ($sentCount -gt 0) {
            Write-Host "  Found $sentCount emails from $email" -ForegroundColor Green
        }
        
        $totalSent += $sentCount
        $processedMembers++
        Start-Sleep -Seconds 5
    }
    catch {
        Write-Host "  Error processing email" -ForegroundColor Red
    }
    
    # Add small delay to avoid throttling
    Start-Sleep -Milliseconds 100
}

# Output results
Write-Host "`n=== RESULTS ===" -ForegroundColor Cyan
Write-Host "Group: $groupName" -ForegroundColor White
Write-Host "Date Range: $($startDate.ToString('yyyy-MM-dd')) to $($endDate.ToString('yyyy-MM-dd'))" -ForegroundColor White
Write-Host "Members Processed: $processedMembers of $($members.Count)" -ForegroundColor White
Write-Host "Total Emails Sent: $totalSent" -ForegroundColor Green

# Disconnect
#Disconnect-ExchangeOnline -Confirm:$false