Import-Module ActiveDirectory

$DomainDN = (Get-ADDomain).DistinguishedName
$DisabledOU = "OU=Disabled Users,OU=Company,$DomainDN"
$CSVPath = "C:\ADLab\csv\offboard-users.csv"

$TempPassword = ConvertTo-SecureString "DisabledUser123!" -AsPlainText -Force


Import-Csv $CSVPath | ForEach-Object {
    $Username = $_.Username
    $Reason = $_.Reason

    try {
        $User = Get-ADUser -Identity $Username -Properties MemberOf, DistinguishedName

        # Disable account
        Disable-ADAccount -Identity $User.SamAccountName

        # Reset password
        Set-ADAccountPassword -Identity $User.SamAccountName -Reset -NewPassword $TempPassword

        # Remove from all groups except Domain Users
        $User.MemberOf | ForEach-Object {
            Remove-ADGroupMember -Identity $_ -Members $User.SamAccountName -Confirm:$false
        }

        # Update description
        Set-ADUser -Identity $User.SamAccountName -Description "OFFBOARDED - $Reason - $(Get-Date -Format 'yyyy-MM-dd')"

        # Move to Disabled Users OU
        Move-ADObject -Identity $User.DistinguishedName -TargetPath $DisabledOU

        Write-Host "Successfully offboarded: $Username" -ForegroundColor Green
    }
    catch {
        Write-Host "Failed to offboard $Username. Error: $_" -ForegroundColor Red
    }
}
