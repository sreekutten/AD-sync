# ==========================================
# Azure Automation Runbook
# Create AD User (POC)
# ==========================================

Import-Module ActiveDirectory

try {

    # Sample Employee Details
    $FirstName = "POC"
    $LastName = "User"
    $DisplayName = "POC User"
    $EmployeeID = "EMP001"
    $Email = "poc.user@boomidev.local"
    $Department = "IT"
    $Title = "Software Engineer"
    $Office = "Chennai"

    $SamAccountName = "pocuser01"
    $UPN = "$SamAccountName@boomidev.local"

    # Password
    $Password = ConvertTo-SecureString "DarwinBox@12345" -AsPlainText -Force

    # Check if user already exists
    $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$SamAccountName'" -ErrorAction SilentlyContinue

    if ($ExistingUser) {
        Write-Output "User already exists."
        return
    }

    # Create User
    New-ADUser `
        -Name $DisplayName `
        -GivenName $FirstName `
        -Surname $LastName `
        -DisplayName $DisplayName `
        -SamAccountName $SamAccountName `
        -UserPrincipalName $UPN `
        -EmailAddress $Email `
        -EmployeeID $EmployeeID `
        -Department $Department `
        -Title $Title `
        -Office $Office `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $true `
        -Path "CN=Users,DC=boomidev,DC=local"

    Write-Output "User created successfully."

}
catch {

    Write-Output "Error occurred."

    Write-Output $_.Exception.Message

}