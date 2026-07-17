$DomainDN = (Get-ADDomain).DistinguishedName

Import-Csv C:\ADLab\users.csv | ForEach-Object {
    $Username = $_.Username
    $Department = $_.Department
    $GroupName = "${Department}_Users"

    Add-ADGroupMember -Identity $GroupName -Members $Username
}
