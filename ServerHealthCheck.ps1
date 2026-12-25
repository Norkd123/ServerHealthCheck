# ==============================================
# Project : Server Health Check Automation
# Version : 1.0
# Purpose : Check last reboot of multiple servers
# ==============================================

$Servers = Get-Content "C:\devop\servers.txt"

$Results = foreach ($Server in $Servers) {

    try {

        $OS = Get-CimInstance `
            -ClassName Win32_OperatingSystem `
            -ComputerName $Server `
            -ErrorAction Stop

        [PSCustomObject]@{
            ServerName     = $Server
            LastBootTime   = $OS.LastBootUpTime
            Status         = "Success"
        }

    }
    catch {

        [PSCustomObject]@{
            ServerName     = $Server
            LastBootTime   = $null
            Status         = "Failed: $($_.Exception.Message)"
        }

    }

}

$Results | Format-Table -AutoSize

$Results | Export-Csv `
    -Path "C:\devop\Reports\LastRebootReport.csv" `
    -NoTypeInformation