Write-Output "=== Consulta en segundo plano ==="
$job = Start-Job -ScriptBlock { (Get-Process).Count }
Wait-Job $job | Out-Null
$conteo = Receive-Job $job
Remove-Job $job
Write-Output "Procesos contados en el job: $conteo"
Write-Output ""
