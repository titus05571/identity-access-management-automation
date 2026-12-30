# Import employee records from the HR dataset
$users = Import-Csv -Path "$PSScriptRoot/../data/users.csv"

# Filter active employees
$activeUsers = @($users | Where-Object { $_.Status -eq "Active" })

# Count active employees
$totalActiveUsers = $activeUsers.Count

# Generate email addresses and display employee information
foreach ($user in $activeUsers) {
    $email = "$($user.FirstName).$($user.LastName)@example.com".ToLower()

    Write-Host "$($user.FirstName) $($user.LastName) | $email | $($user.Department)"
}

# Display total number of active employees
Write-Host ""
Write-Host "Total active users: $totalActiveUsers"