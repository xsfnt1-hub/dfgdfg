Write-Host "بدء تحسين الأداء ووضع الألعاب..." -ForegroundColor Green

# تنظيف الملفات المؤقتة
$paths = @("$env:TEMP","C:\Windows\Temp","C:\Windows\Prefetch")
foreach ($p in $paths) {
    if (Test-Path $p) { Remove-Item $p\* -Recurse -Force -ErrorAction SilentlyContinue }
}

# ضبط خطة الطاقة High Performance


# تفريغ الرام
[void][System.GC]::Collect()
[void][System.GC]::WaitForPendingFinalizers()

# تعديل أولويات بعض العمليات
$procs = "explorer","SearchIndexer","OneDrive"
foreach ($proc in $procs) {
    Get-Process -Name $proc -ErrorAction SilentlyContinue | ForEach-Object { $_.PriorityClass = "BelowNormal" }
}

# إيقاف خدمات غير ضرورية للألعاب
$services = "SysMain","DiagTrack","WSearch","XboxGipSvc"
foreach ($s in $services) {
    if (Get-Service $s -ErrorAction SilentlyContinue) { Stop-Service $s -Force -ErrorAction SilentlyContinue }
}


Pause