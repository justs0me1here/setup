$listOfSoftware = @(
    'Google.AndroidStudio',
    'Google.Chrome',
    'JetBrains.IntelliJIDEA.Community',
    'Microsoft.VisualStudioCode',
    'Python.Python.3.13'
) 


Write-Host "Voulez-vous lancer l'installation des logiciels suivants : "

foreach ($software in $listOfSoftware){
    Write-Host "$software" -ForegroundColor White -BackgroundColor DarkRed
}

$answer = Read-Host "Alors ?"
if ($answer.ToLower() -eq "yes"){

    foreach ($software in $listOfSoftware){
    Write-Host "-> Installation de : $software..." -ForegroundColor Cyan
    winget install --id $software --source winget --accept-package-agreements  --accept-source-agreements
    Read-Host "Appuie sur Entrée pour continuer"

    }
} else{
    Write-Host "Installation annulée " -ForegroundColor Yellow
    Start-Sleep -Seconds 3
    exit 
}



