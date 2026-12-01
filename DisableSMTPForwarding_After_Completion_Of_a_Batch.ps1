$users = Import-Csv "C:\Users\Math\Documents\GOOGLE WORKSPACE MIGRATION OF MAILBOX TO OFFICE 365\Batch1.csv"

foreach ($user in $users) {
    Set-Mailbox -Identity $user.EmailAddress `
        -ForwardingSmtpAddress $null `
        -ForwardingAddress $null `
        -DeliverToMailboxAndForward $false

    Write-Host "Forwarding disabled for $($user.EmailAddress)" -ForegroundColor Green
}