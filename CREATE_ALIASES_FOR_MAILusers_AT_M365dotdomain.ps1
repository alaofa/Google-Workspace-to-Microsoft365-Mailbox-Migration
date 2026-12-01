# Import the same CSV used to create MailUsers
$Users = Import-Csv "C:\Users\Math\Desktop\GOOGLE WORKSPACE MIGRATION\mailusers.csv"

foreach ($User in $Users) {

    # Get user email address from CSV
    $UPN = $User.MicrosoftOnlineServicesID

    # Generate Microsoft 365 routing alias
    $Alias = $UPN -replace '@Contoso\.com$', '@m365.contoso.com'

    try {

        # Retrieve existing MailUser
        $MailUser = Get-MailUser -Identity $UPN -ErrorAction Stop

        # Skip if alias already exists
        if ($MailUser.EmailAddresses -contains "smtp:$Alias") {
            Write-Host "Already exists: $Alias" -ForegroundColor Yellow
            continue
        }

        # Add SMTP alias
        Set-MailUser `
            -Identity $UPN `
            -EmailAddresses @{Add="smtp:$Alias"} `
            -ErrorAction Stop

        Write-Host "Successfully added: $Alias" -ForegroundColor Green

    }
    catch {
        Write-Host "Failed for ${UPN}: $_" -ForegroundColor Red
    }
}