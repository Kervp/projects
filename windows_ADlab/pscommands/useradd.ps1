$DefaultPassword = ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force
$DomainDN = (Get-ADDomain).DistinguishedName
$DomainDNS = (Get-ADDomain).DNSRoot

Import-Csv C:\ADLab\users.csv | ForEach-Object {
    $Username = $_.Username
    $OU = "OU=$($_.Department),OU=Users,OU=Company,$DomainDN"

    if (Get-ADUser -Filter "SamAccountName -eq '$Username'" -ErrorAction SilentlyContinue) {
    }
    
    else {
        New-ADUser `
            -Name "$($_.FirstName) $($_.LastName)" `
            -GivenName $_.FirstName `
            -Surname $_.LastName `
            -SamAccountName $Username `
            -UserPrincipalName "$Username@$DomainDNS" `
            -Department $_.Department `
            -Path $OU `
            -AccountPassword $DefaultPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true
    }
}
