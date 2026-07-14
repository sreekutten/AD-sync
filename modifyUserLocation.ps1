param (
    [Parameter(Mandatory = $true)]
    [string]$UserPrincipalName
)

Import-Module ActiveDirectory

try {

    # Find the user by UPN
    $user = Get-ADUser -Filter "UserPrincipalName -eq '$UserPrincipalName'" -ErrorAction Stop

    if (-not $user) {
        Write-Output "User '$UserPrincipalName' not found."
        return
    }

    # Update Office location
    Set-ADUser `
        -Identity $user.DistinguishedName `
        -Office "Kochi" `
        -ErrorAction Stop

    Write-Output "Office location updated to 'Kochi' for user '$UserPrincipalName'."

}
catch {
    Write-Output "Error updating user."
    Write-Output $_.Exception.Message
}