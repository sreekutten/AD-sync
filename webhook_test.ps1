param (
    [Parameter(Mandatory = $false)]
    [object]$WebhookData
)

Write-Output "Runbook started"

if ($WebhookData) {
    Write-Output "Webhook request received"
    Write-Output "Received body:"
    Write-Output $WebhookData.RequestBody
}
else {
    Write-Output "No webhook data received"
}