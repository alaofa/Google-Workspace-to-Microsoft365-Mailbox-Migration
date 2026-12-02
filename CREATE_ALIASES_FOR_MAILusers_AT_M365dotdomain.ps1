$Users = Import-Csv "C:\Users\Math\Desktop\GOOGLE WORKSPACE MIGRATION\mailusers.csv"

foreach ($User in $Users) {

    try {

        # Get existing MailUser
        $MailUser = Get-MailUser -Identity $User.MicrosoftOnlineServicesID -ErrorAction Stop

        # Extract username
        $Username = ($User.MicrosoftOnlineServicesID -split "@")[0]

        # Generate new alias
        $NewAlias = "$Username@m365.mathiaslab.online"

        # Check if alias exists
        if ($MailUser.EmailAddresses -contains "smtp:$NewAlias") {

            Write-Host "Already exists: $NewAlias" -ForegroundColor Yellow

        }
        else {

            # Add new alias
            Set-MailUser -Identity $MailUser.Identity `
                -EmailAddresses @{Add="smtp:$NewAlias"} `
                -ErrorAction Stop

            Write-Host "Added: $NewAlias" -ForegroundColor Green
        }

    }
    catch {

        Write-Host "Failed: $($User.MicrosoftOnlineServicesID) - $($_.Exception.Message)" -ForegroundColor Red

    }
}