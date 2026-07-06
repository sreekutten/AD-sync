param (
    [Parameter(Mandatory = $false)]
    [object]$WebhookData
)

Import-Module ActiveDirectory

try {

    # Check whether data came through the webhook
    if ($null -eq $WebhookData) {
        throw "No webhook data received."
    }

    # Get JSON body sent to the webhook
    $InputJson = $WebhookData.RequestBody

    Write-Output "Employee JSON received from webhook."
    Write-Output ""

    # Parse the JSON input
    $payload = $InputJson | ConvertFrom-Json

    foreach ($employee in $payload.employee_data) {

        $upn = $employee.company_email_id

        Write-Output "Checking user with UPN: $upn"

        # Search user by UserPrincipalName
        $user = Get-ADUser `
            -Filter "UserPrincipalName -eq '$upn'" `
            -Properties DisplayName, UserPrincipalName, DistinguishedName

        if ($user) {

            Write-Output "User exists in Active Directory."
            Write-Output "--------------------------------"
            Write-Output "Name              : $($user.Name)"
            Write-Output "Display Name      : $($user.DisplayName)"
            Write-Output "UserPrincipalName : $($user.UserPrincipalName)"
            Write-Output "DistinguishedName : $($user.DistinguishedName)"
        }
        else {

            Write-Output "User does not exist in Active Directory."
        }

        Write-Output ""
    }
}
catch {

    Write-Output "Error occurred while querying Active Directory."
    Write-Output $_.Exception.Message
}