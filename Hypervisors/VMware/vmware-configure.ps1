# ==================================================
# Admin Check
# ==================================================

if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"cd '$($PWD.Path)' ; & '$($myInvocation.InvocationName)'`"" -Verb RunAs
    Exit
}

# ==================================================
# VMware Configuration Script
# ==================================================

$CPUID_String = (Get-CimInstance -ClassName Win32_Processor).Manufacturer

# Default directory to search for .vmx files
$defaultDirectory = "C:\Path\To\VMs"

if (-not (Test-Path $defaultDirectory)) {
    Write-Host "Default directory '$defaultDirectory' not found." -ForegroundColor Yellow
    $defaultDirectory = Read-Host "Enter directory to search for .vmx files"
    if (-not (Test-Path $defaultDirectory)) {
        Write-Host "Directory does not exist. Exiting." -ForegroundColor Red
        exit 1
    }
}

# Get a list of .vmx files in the directory
$vmxFiles = Get-ChildItem -Path $defaultDirectory -Filter *.vmx -ErrorAction SilentlyContinue

if (-not $vmxFiles -or $vmxFiles.Count -eq 0) {
    Write-Host "No .vmx files found under '$defaultDirectory'." -ForegroundColor Red
    exit 1
}

# Prompt the user to choose a .vmx file
Write-Host "`n  # Available VMware VMX Files:`n"
for ($i = 0; $i -lt $vmxFiles.Length; $i++) {
    Write-Host "$($i + 1): $($vmxFiles[$i].FullName)"
}

$selection = Read-Host "`nEnter the number of the .vmx file you want to modify"

if ($selection -match '^\d+$' -and $selection -gt 0 -and $selection -le $vmxFiles.Length) {
    $vmxPath = $vmxFiles[$selection - 1].FullName
    Write-Host "`nYou have selected:`n$vmxPath`n" -ForegroundColor Cyan

    # Create backup before modifying
    $timestamp = (Get-Date).ToString("yyyyMMdd-HHmmss")
    $backupPath = "$vmxPath.bak.$timestamp"
    Copy-Item -Path $vmxPath -Destination $backupPath -ErrorAction Stop
    Write-Host "  # Backup created at: $backupPath`n" -ForegroundColor Green

    # ==================================================
    # Storage Config
    # ==================================================
    # Important: VMware disk controller (SCSI/NVMe) types can affect OS driver compatibility.
    # You can change controllers inside the VM settings. Disk identifiers (product/vendor IDs)
    # below are for aesthetic or identification purposes only.

    # ==================================================
    # CPU Configuration
    # ==================================================
    # CPUID: Modify to mask CPU features or vendor.
    # RDTSC: Read Time-Stamp Counter; can affect timing-based detection.
    # SSE flags can reflect host CPU.
    # VMware supports `monitor_control` keys for finer control of instruction emulation.

    # ==================================================
    # SMBIOS / DMI
    # ==================================================
    # DMI BIOS Information (Type 0)
    # DMI System Information (Type 1)
    # DMI Base Board Information (Type 2)
    # DMI System Enclosure or Chassis (Type 3)
    # DMI Processor Information (Type 4)
    # DMI OEM Strings (Type 11)
    # These are informational and reflective of host data by default,
    # but you can override or mask them with the reflectHost and noOEMStrings keys.

    # Entries to add to the .vmx file
    $entries = @"
# ==================================================
# VMware Advanced Configuration Additions
# ==================================================

# ===== CPU / Hypervisor and Timing =====
cpuid.disable_apicExtRegs = "TRUE"
cpuid.1.eax = "0---:----:----:----:----:----:----:----"
cpuid.1.ecx = "0---:----:----:----:----:----:----:----"
cpuid.1.edx = "0---:----:----:----:----:----:----:----"
hypervisor.cpuid.v0 = "FALSE"
monitor_control.enable_fullcpuid = "TRUE"
monitor_control.virtual_rdtsc = "false"

monitor_control.restrict_backdoor = "true"
monitor_control.disable_directexec = "true"
monitor_control.disable_chksimd = "true"
monitor_control.disable_ntreloc = "true"
monitor_control.disable_selfmod = "true"
monitor_control.disable_reloc = "true"
monitor_control.disable_btinout = "true"
monitor_control.disable_btmemspace = "true"
monitor_control.disable_btpriv = "true"
monitor_control.disable_btseg = "true"

# ===== SMBIOS / DMI Reflection =====
# Type 0 - BIOS
# Type 1 - System
# Type 2 - Base Board
# Type 3 - Chassis
# Type 4 - Processor
# Type 11 - OEM Strings
board-id.reflectHost = "TRUE"
hw.model.reflectHost = "TRUE"
serialNumber.reflectHost = "TRUE"
smbios.reflectHost = "TRUE"
SMBIOS.noOEMStrings = "TRUE"

# ===== Isolation / Tools =====
isolation.tools.getPtrLocation.disable = "TRUE"
isolation.tools.setPtrLocation.disable = "TRUE"
isolation.tools.setVersion.disable = "TRUE"
isolation.tools.getVersion.disable = "TRUE"

# ===== Storage / Network =====
scsi0:0.productID = "Samsung SSD 980 500GB"
scsi0:0.vendorID = "Samsung"
nvme0:0.productID = "Samsung SSD 980 500GB"
nvme0:0.vendorID = "Samsung"

ethernet0.address = "24:C3:43:A6:BF:8E"

# ==================================================
# Optional Testing and Experimental Controls
# ==================================================
### TESTING ###
# vmGenCounter.enable = "FALSE"
# monitor_control.disable_hvsim_clusters = "TRUE"
# monitor_control.disable_apichv = "TRUE"
# monitor_control.disable_nmi = "TRUE"
# monitor_control.disable_acpi = "TRUE"
# monitor_control.disable_cpenable = "TRUE"
# monitor_control.disable_hv = "TRUE"
# monitor_control.disable_hotadd = "TRUE"
# monitor_control.disable_pmu = "TRUE"
# monitor_control.disable_rdtscp = "TRUE"
# monitor_control.disable_vapic = "TRUE"
# monitor_control.disable_vhv = "TRUE"
# monitor_control.disable_vmtrr = "TRUE"
# monitor_control.disable_x2apic = "TRUE"
# tools.syncTime = "FALSE"
# isolation.tools.copy.disable = "TRUE"
# isolation.tools.paste.disable = "TRUE"
# isolation.tools.dnd.disable = "TRUE"
# isolation.tools.hgfs.disable = "TRUE"
# mks.enable3d = "FALSE"
# svga.vramSize = "16384"
# vhv.enable = "FALSE"

# ==================================================
# End of VMware Advanced Configuration
# ==================================================
"@

    # Add entries to the .vmx file
    Add-Content -Path $vmxPath -Value $entries

    Write-Host "`n  # Success — VMware configuration entries added to:`n  $vmxPath" -ForegroundColor Green
    Write-Host "  # Backup saved to:`n  $backupPath`n" -ForegroundColor Yellow
}
else {
    Write-Host "`n  # Invalid selection. Please run the script again and choose a valid number." -ForegroundColor Red
}

# ==================================================
# Reference
# ==================================================
# - https://en.wikipedia.org/wiki/CPUID
# - VMware .vmx Reference:
#   https://kb.vmware.com/s/article/1003486
# - Use at your own discretion; always back up .vmx files.
