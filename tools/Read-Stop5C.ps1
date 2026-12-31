# Interpret a transcribed STOP 0x5C. No device or disk access.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Screen5C)
$ErrorActionPreference = 'Stop'

# These are observations from two symbol-matched ARM64 kernels. Reject
# unrelated or incomplete combinations and keep the original numbers.
function Get-Nx5CHint([string[]]$P) {
    if ($P.Count -ne 4 -or $P -contains '?') { return }
    switch ($P[0]) {
        '0x0000000033636947' {
            if ($P[1] -eq '0x0000000000001001') {
                if ($P[2] -eq '0x0000000000000070') { return 'GICv3 redistributor GICR_PROPBASER readback' }
                if ($P[2] -eq '0x0000000000000078') { return 'GICv3 redistributor GICR_PENDBASER readback' }
            }
        }
        '0x0000000020737449' {
            if ($P[1] -match '^0x0{12}100[123]$') { return 'GIC interrupt translation service (ITS) setup' }
        }
        '0x0000000000007000' {
            if ($P[1] -eq '0x0000000000000003' -and $P[2] -eq '0x0000000000000001') {
                return 'late boot-processor interrupt remapping'
            }
        }
        '0x0000000000008200' {
            if ($P[2] -match '^0xFFFF' -and $P[3] -in '0x00000000000000C2','0x00000000000000D1') {
                return 'ACPI power register setup'
            }
            if ($P[2] -match '^0xFFFF' -and $P[3] -in '0x00000000000009D4','0x00000000000009E5') {
                return 'HAL tiled memory map setup'
            }
        }
        '0x0000000000000110' { return 'timer initialization or operation' }
        '0x0000000000000113' { return 'timer or clock interrupt programming' }
        '0x0000000000000200' { return 'interrupt controller setup or routing' }
        '0x0000000000000201' { return 'interprocessor or clock interrupt request' }
        '0x0000000000000202' { return 'interrupt line setup' }
        '0x0000000000000203' { return 'interrupt handling or a recorded controller problem' }
        '0x0000000000000310' { return 'cache initialization' }
        '0x0000000000005000' { return 'EFI initialization' }
        '0x0000000000008100' { return 'WHEA physical mapping' }
        '0x0000000000009000' { return 'performance counter profiling setup' }
        '0x0000000000009002' { return 'performance counter allocation' }
    }
}

$parts = $Screen5C.Trim() -split '[,\s]+'
if ($parts.Count -ne 4) { throw 'Enter four hexadecimal STOP parameters in order.' }
$values = foreach ($part in $parts) {
    if ($part -notmatch '^(?:0x)?([0-9a-f]{1,16})$') { throw 'Invalid hexadecimal value.' }
    '0x{0:X16}' -f [Convert]::ToUInt64($Matches[1],16)
}
$hint = Get-Nx5CHint $values
"STOP 0x0000005C ($($values -join ', '))"
if ($hint) { "Possible area from reference builds - $hint" }
else { 'No matching reference pattern. Preserve the four values for review.' }
