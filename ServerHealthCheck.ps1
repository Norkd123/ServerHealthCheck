# ==============================================
# Project : Server Health Check Automation
# Version : 1.1& "C:\devop\ServerHealthCheck.ps1"
# Purpose : Check last reboot of multiple servers
# ==============================================

$Servers = Get-Content "C:\devop\servers.txt"

$Results = foreach ($Server in $Servers) {

    try {

        $OS = Get-CimInstance `
            -ClassName Win32_OperatingSystem `
            -ComputerName $Server `
            -ErrorAction Stop
        
        $Uptime = (Get-Date) - $OS.LastBootUpTime

        [PSCustomObject]@{
            ServerName     = $Server
            LastBootTime   = $OS.LastBootUpTime
            UptimeDays = $Uptime.Days
            Status         = "Success"

            
        }

    }
    catch {

        [PSCustomObject]@{
            ServerName     = $Server
            LastBootTime   = "0"
            UptimeDays = "0"
            Status         = "Success"
        }

    }

}

$Results | Format-Table -AutoSize

$Results | Export-Csv `
    -Path "C:\devop\Reports\LastRebootReport.csv" `
    -NoTypeInformation