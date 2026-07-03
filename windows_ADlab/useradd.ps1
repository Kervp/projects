Import-Csv C:\ADlab\users.csv | ForEach-Object {
    $username = $_.Username

    if (Get-ADUser -Filter "SamAccountName -eq '$username'" -ErrorAction SilentlyContinue) {
    }
    else {
        New-ADUser `
            -Name "$($_.FirstName) $($_.LastName)" `
            -GivenName $_.FirstName `
            -Surname $_.LastName `
            -SamAccountName $username `
            -UserPrincipalName "$username@yourdomain.local" `
            -Path "OU=Users,DC=yourdomain,DC=local" `
            -AccountPassword (ConvertTo-SecureString "Password123!" -AsPlainText -Force) `
            -Enabled $true
    }
}
