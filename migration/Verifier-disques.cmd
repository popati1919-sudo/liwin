@echo off
setlocal
title Liwin - Inventaire avant migration
echo Correspondance des lettres Windows avec les disques physiques
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; try { foreach ($d in Get-Disk | Sort-Object Number) { Write-Host ('Disque {0} - {1} - {2:N1} Gio - {3}' -f $d.Number,$d.FriendlyName,($d.Size/1GB),$d.BusType); Get-Partition -DiskNumber $d.Number | Sort-Object PartitionNumber | ForEach-Object { $p=$_; $v=if($p.DriveLetter){Get-Volume -DriveLetter $p.DriveLetter -ErrorAction SilentlyContinue}; [pscustomobject]@{Partition=$p.PartitionNumber; Lettre=$p.DriveLetter; Type=$p.Type; TailleGio=[math]::Round($p.Size/1GB,1); LibreGio=if($v){[math]::Round($v.SizeRemaining/1GB,1)}} } | Format-Table -AutoSize | Out-Host } } catch { Write-Host $_.Exception.Message; exit 1 }"
pause
