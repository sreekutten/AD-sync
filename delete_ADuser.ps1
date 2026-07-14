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

    # Delete the user
    Remove-ADUser -Identity $user.DistinguishedName -Confirm:$false -ErrorAction Stop

    Write-Output "User '$UserPrincipalName' deleted successfully."

}
catch {
    Write-Output $_.Exception.Message
}