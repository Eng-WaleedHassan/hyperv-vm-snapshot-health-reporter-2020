# Flag Hyper-V checkpoints older than 48 hours
Import-Module Hyper-V
Get-VM | Get-VMSnapshot | Where-Object { $_.CreationTime -lt (Get-Date).AddHours(-48) } | Select-Object VMName, Name, CreationTime | Format-Table -AutoSize
