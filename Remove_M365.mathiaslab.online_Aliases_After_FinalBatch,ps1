# Define the alias domain
$AliasDomain = "m365.contoso.com"

# Get all mailboxes
$Mailboxes = Get-EXOMailbox -ResultSize Unlimited -Properties EmailAddresses

foreach ($Mailbox in $Mailboxes) {

    # Find aliases matching the domain
    $Aliases = $Mailbox.EmailAddresses | Where-Object {
        $_ -clike "smtp:*@$AliasDomain"
    }

    foreach ($Alias in $Aliases) {

        # Remove the alias
        Set-Mailbox -Identity $Mailbox.UserPrincipalName `
            -EmailAddresses @{Remove = $Alias.ToString()}

        Write-Host "Removed $Alias from $($Mailbox.UserPrincipalName)" -ForegroundColor Green
    }
}

Write-Host "Alias removal completed!" -ForegroundColor Cyan