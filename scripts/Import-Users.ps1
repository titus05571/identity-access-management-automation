# Import employee records from the HR dataset
try {
    $users = @(Import-Csv -Path "$PSScriptRoot/../data/users.csv" -ErrorAction Stop)
}
catch {
    Write-Error "Failed to import CSV file: $($_.Exception.Message)"
    exit 1
}

# Define allowed employee statuses
$validStatuses = @("Active", "Inactive")
# Define allowed departments
$validDepartments = @("Finance", "Marketing", "HR", "IT")
# Define allowed roles
$validRoles = @("Analyst", "Editor", "Recruiter", "Developer", "Administrator")
# Define allowed employee IDs
$validEmployeeIDs = @(1001, 1002, 1003, 1004, 1005, 1006, 1007, 1008, 1009)
# Initialize a hash set to track unique employee IDs
$employeeIDs = [System.Collections.Generic.HashSet[string]]::new()
# Validate employee records
$validatedUsers = @(foreach ($user in $users) {

        # Validate employee status
        if ($user.Status -notin $validStatuses) {
            Write-Warning "Employee $($user.EmployeeID): Invalid status"
            continue
        }
        # Validate role
        if ($user.Role -notin $validRoles) {
            Write-Warning "Employee $($user.EmployeeID): Invalid role"
            continue
        }
        # Validate department
        if ($user.Department -notin $validDepartments) {
            Write-Warning "Employee $($user.EmployeeID): Invalid department"
            continue
        }
        # Validate first name
        if ([string]::IsNullOrWhiteSpace($user.FirstName)) {
            Write-Warning "Employee $($user.EmployeeID): Missing first name"
            continue
        }
        # Validate last name
        if ([string]::IsNullOrWhiteSpace($user.LastName)) {
            Write-Warning "Employee $($user.EmployeeID): Missing last name"
            continue
        }
        # Validate employee ID
        if ($user.EmployeeID -notin $validEmployeeIDs) {
            Write-Warning "Employee $($user.EmployeeID): Invalid employee ID"
            continue
        }
        # Check for duplicate employee ID
        if (-not $employeeIDs.Add($user.EmployeeID)) {
            Write-Warning "Employee $($user.EmployeeID): Duplicate employee ID"
            continue
        }
        # Return valid employee
        $user
    })

# Filter active employees
$activeUsers = @($validatedUsers | Where-Object {
        $_.Status -eq "Active"
    })

# Generate email addresses
foreach ($user in $activeUsers) {
    $email = "$($user.FirstName).$($user.LastName)@example.com".ToLower()

    Write-Host "$($user.FirstName) $($user.LastName) | $email | $($user.Department)"
}

# Display validation summary
Write-Host ""
Write-Host "Total employees: $($users.Count)"
Write-Host "Valid employees: $($validatedUsers.Count)"
Write-Host "Invalid employees: $($users.Count - $validatedUsers.Count)"
Write-Host "Active employees: $($activeUsers.Count)"