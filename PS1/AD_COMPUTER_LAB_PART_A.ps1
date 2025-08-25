#Written By Noah Zyskowski
#Written on 9-25-24
#Written for: AD Computer Lab Part A
#--------------------------------------------

Get-ADComputer -Filter "Name -Like '*'" -Properties "OperatingSystemVersion", "OperatingSystem", "WhenCreated"
#This Uses the Active Directory Module to Grab all the possible outputs for the "Name" Filter. Then Sets the properties I want.
| Sort-Object Name
#Sorts Object to Organize the list by Alphabetical Value.
| Format-Table "Name", "OperatingSystemVersion", "OperatingSystem", "WhenCreated"
#Formats the Table to make a clean, consice output of what I want.

