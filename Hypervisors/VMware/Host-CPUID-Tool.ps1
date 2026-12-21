# Set custom VMware guest CPUID string reflecting host
# https://en.wikipedia.org/wiki/CPUID

$processorId = (Get-CimInstance Win32_Processor).ProcessorId
$edxBin = [Convert]::ToString([Convert]::ToUInt32($processorId.Substring(0, 8), 16), 2).PadLeft(32, '0')
$eaxBin = [Convert]::ToString([Convert]::ToUInt32($processorId.Substring(8, 8), 16), 2).PadLeft(32, '0')

Write-Host @"
CPU ProcessorId (HEX):  [$processorId]

EDX (Hex & Binary):     [$($processorId.Substring(0, 8))] = [$edxBin]
EAX (Hex & Binary):     [$($processorId.Substring(8, 8))] = [$eaxBin]

Add these lines to your *.vmx config:
cpuid.1.edx = "$edxBin"
cpuid.1.eax = "$eaxBin"
"@
