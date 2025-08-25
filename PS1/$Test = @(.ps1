$Test = @(
    "ITN-Desktop-01"
    "ITN-Desktop-03"
)
Invoke-Command -ComputerName $Test -ScriptBlock{ 

    Get-ComputerInfo | Format-Table PSComputerName, OsInstallDate, OsVersion, OsBuildNumber 
}