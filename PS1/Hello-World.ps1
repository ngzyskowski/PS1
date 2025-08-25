
$User_Input = Read-Host "Welcome To My first Powershell Script! Please Choose The Number of the item you want to open
1. Google Chrome
2. Visual Studio Code
"
#Basic Input System With Promp

if ($User_Input -eq 1)
    {Start-Process -}
elseif ($User_Input -eq 2) {
    Start-Process "C:\Users\nzyskowski\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Visual Studio Code\Visual Studio Code.lnk"}
#Basic If-Elif Sturcture to determine next action.