$scriptPath = "C:\Users\User\Documents\Yarona_Bus_times_automation\API_exact.py"

while ($true) {
    $now = Get-Date
    $todayStart = Get-Date -Hour 4 -Minute 45 -Second 0
    $todayEnd = Get-Date -Hour 21 -Minute 30 -Second 0

    if ($now -ge $todayStart -and $now -le $todayEnd) {
        Write-Host "✅ Running ETL at $now"
        try {
            python $scriptPath
        } catch {
            Write-Host "❌ Error running Python script: $_"
        }5
    } else {
        Write-Host "⏳ Outside allowed time window: $now"
    }

    Start-Sleep -Seconds 10
} 