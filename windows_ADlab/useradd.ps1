$DefaultPassword = ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force
$Domain = "corp.contoso.com"

Import-Csv C:\users.csv | ForEach-Object {
    $OU = "OU=$($_.Department),OU=Users,OU=Company,DC=corp,DC=contoso,DC=com"

    New-ADUser `
        -Name "$($_.FirstName) $($_.LastName)" `
        -GivenName $_.FirstName `
        -Surname $_.LastName `
        -SamAccountName $_.Username `
        -UserPrincipalName "$($_.Username)@$Domain" `
        -Department $_.Department `
        -Path $OU `
        -AccountPassword $DefaultPassword `
        -Enabled $true `
        -ChangePasswordAtLogon $true
}
