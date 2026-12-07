cd ./Source_Files

../Ophis/ophis.exe ./build.asm ../assembled_metroid.nes -6510

# Replace the jump gravity
$filePath = "assembled_metroid.nes"
[byte[]]$bytes = [System.IO.File]::ReadAllBytes($filePath)

# This changes the high boot gravity only 

[byte[]]$find =     0xA0, 0x12, 0x84, 0xA3, 0x60; # ldy #$12 | sta $A3 | rts
[byte[]]$replace =  0xA0, 0x0B, 0x84, 0xA3, 0x60; # ldy #$0B | sta $A3 | rts

for ($i = 0; $i -le ($bytes.Length - $find.Length); $i++) {
    $match = $true
    for ($j = 0; $j -lt $find.Length; $j++) {
        if ($bytes[$i + $j] -ne $find[$j]) {
            $match = $false
            break
        }
    }
    if ($match) {
        for ($j = 0; $j -lt $replace.Length; $j++) {
            $bytes[$i + $j] = $replace[$j]
        }
        $i += $find.Length - 1 # Advance past the replaced bytes
    }
}

[System.IO.File]::WriteAllBytes($filePath, $bytes)

cd ..