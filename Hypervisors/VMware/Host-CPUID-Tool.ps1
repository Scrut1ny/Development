# Set custom VMware guest CPUID string reflecting host
# https://en.wikipedia.org/wiki/CPUID

$id = (Get-CimInstance Win32_Processor)[0].ProcessorId
$edx, $eax = 0, 8 | % { [Convert]::ToString([uint32]"0x$($id.Substring($_,8))", 2).PadLeft(32, '0') }

@"
CPU ProcessorId (HEX):  [$id]

EDX (Hex & Binary):     [$($id.Substring(0,8))] = [$edx]
EAX (Hex & Binary):     [$($id.Substring(8,8))] = [$eax]

Add these lines to your *.vmx config:
cpuid.1.edx = "$edx"
cpuid.1.eax = "$eax"
"@
