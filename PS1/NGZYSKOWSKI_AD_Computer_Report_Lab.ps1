#Written By Noah Zyskowski
#Written on 9-26-24
#Written for Powershell lab #4
#---------------------------------------------------------
Set-Location $home 
#Sets Current Directory to your Home Directory
C:\Users[your name] mkdir PSTest 
#Makes a folder called PSTESt in your Current Directory
Set-Location PSTest
 #Sets Current Directory To the PSTest Folder
.\file-1.txt 
#Creates a new file named "file-1"
add-content -path .\file-1.txt -value "test" 
#Outputs to the neww file-1 
.\file-2.txt 
#Same Structure for file one. 
.\file-2.txt -value "test(0)" copy-item -path .\file-2.txt -destination C:\Users\Josh\PSTest\file-2-copy.txt 
#copies path / items to new file
remove-item -path .\file-2.txt 
#Deletes the file.