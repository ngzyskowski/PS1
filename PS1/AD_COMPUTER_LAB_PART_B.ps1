#Written By Noah Zyskowski
#Written on 9-25-24
#Written for: AD Computer Lab Part B
#--------------------------------------------

$Array_Test = @()
$Array_Test = (Get-ADComputer -filter * | Select-Object Name | Sort-Object Name)
#Intializes Variables & Array to store system names for loop use


for 
    #For loop to iterate through system names & execute.
    ($i = 0; $i -le $Array_Test.Count -1 ;  $i++) 
    {$target = $Array_Test.Name[$i]
    #Prerequistes for the loop, syntax, and parameters.
    If 
        #Uses If-Else structure to test & "Error Handle" if the computer doesn't respond.
        (Test-Connection -TargetName $target -Quiet) 
        #Pings computer to test if its online & Returns value
        { Get-CimInstance -ClassName Win32_BIOS -Computername  $target
        #Uses CIM to acquire all class of BIOS Information from other computers on the network.
        | Format-Table -Property "PSComputerName", "ReleaseDate", "Version" -HideTableHeaders -AutoSize
        #Formatting Purpose to try and make it look as nice as it can with powershell formating
    }
    else {
      write-host $target, " DID NOT RESPOND"
      #If computer did not respond return this
     }
}
#Notes: The array path I took definitely taught me a lot about powershell fundamentals but I ran into issues when it came to formatting the
#output of the code. It turns out that powershell formatting is garbage & overly complex for no reason. I might've taken the CSV file route if
#I were to do this again. Probably could've gone a lot further with the CSV file route by formatting it in Excel & maybe even converting it to
#A PDF file & Emailing it to a user. Good basis code.
  


