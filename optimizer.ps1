# --- KODUN BAŞI ---

# 1. Yönetici Yetkisi Kontrolü (Bu kısım sistem ayarları için şarttır)
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# 2. Ana Menü Fonksiyonu
function Show-Menu {
    Clear-Host
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "       MY OPTIMIZER - v1.0              " -ForegroundColor White
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "1) Geçici Dosyaları Temizle (Temp)"
    Write-Host "2) DNS'i Temizle (Flush DNS)"
    Write-Host "3) Telemetri Servislerini Kapat"
    Write-Host "4) Çıkış"
    Write-Host "==========================================" -ForegroundColor Cyan
}

# 3. İşlem Döngüsü
while ($true) {
    Show-Menu
    $choice = Read-Host "Lütfen bir seçenek seçin (1-4)"

    switch ($choice) {
        1 {
            Write-Host "Temizlik başlıyor..." -ForegroundColor Yellow
            Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
            Write-Host "Tamamlandı!" -ForegroundColor Green
            Start-Sleep -Seconds 2
        }
        2 {
            Write-Host "DNS temizleniyor..." -ForegroundColor Yellow
            ipconfig /flushdns
            Write-Host "Tamamlandı!" -ForegroundColor Green
            Start-Sleep -Seconds 2
        }
        3 {
            Write-Host "Servisler kapatılıyor..." -ForegroundColor Yellow
            # Örnek: Bağlı Kullanıcı Deneyimleri ve Telemetri kapatma
            Stop-Service -Name "DiagTrack" -Force -ErrorAction SilentlyContinue
            Set-Service -Name "DiagTrack" -StartupType Disabled
            Write-Host "Telemetri Kapatıldı!" -ForegroundColor Green
            Start-Sleep -Seconds 2
        }
        4 {
            Write-Host "Güle güle!" -ForegroundColor Cyan
            exit
        }
        default {
            Write-Host "Geçersiz seçim, tekrar dene." -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
}