while ($true) {
    Clear-Host
    if (Get-Command board -ErrorAction SilentlyContinue) {
        & board ls
        if ($LASTEXITCODE -ne 0) {
            Write-Host "$(Get-Date -Format o) board ls failed (exit $LASTEXITCODE)"
        }
    } else {
        Write-Host "$(Get-Date -Format o) board is not on PATH"
    }
    Start-Sleep -Seconds 2
}
