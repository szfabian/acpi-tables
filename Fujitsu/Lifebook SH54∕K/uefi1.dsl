/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembly of uefi1.dat
 *
 * ACPI Data Table [UEFI]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "UEFI"    [UEFI Boot Optimization Table]
[004h 0004 004h]                Table Length : 000002CE
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : 9C
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 01080000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 010h]             UUID Identifier : 0D9FB197-CEFC-4E91-ACB1-2535D9E5A844
[034h 0052 002h]                 Data Offset : 0036

Raw Table Data: Length 718 (0x2CE)

    0000: 55 45 46 49 CE 02 00 00 01 9C 46 55 4A 20 20 20  // UEFI......FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 08 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 97 B1 9F 0D FC CE 91 4E AC B1 25 35  // ...........N..%5
    0030: D9 E5 A8 44 36 00 21 00 00 00 42 00 00 00 43 00  // ...D6.!...B...C.
    0040: 00 00 44 00 00 00 45 00 00 00 46 00 00 00 47 00  // ..D...E...F...G.
    0050: 00 00 48 00 00 00 49 00 00 00 4A 00 00 00 4B 00  // ..H...I...J...K.
    0060: 00 00 4D 00 00 00 51 00 00 00 F2 00 00 00 F1 00  // ..M...Q.........
    0070: 00 00 F3 00 00 00 52 00 00 00 E9 00 00 00 01 00  // ......R.........
    0080: 00 00 02 00 00 00 AB 00 00 00 03 00 00 00 04 00  // ................
    0090: 00 00 05 00 00 00 06 00 00 00 07 00 00 00 08 00  // ................
    00A0: 00 00 09 00 00 00 C1 00 00 00 0A 00 00 00 0B 00  // ................
    00B0: 00 00 0C 00 00 00 0D 00 00 00 0E 00 00 00 83 0C  // ................
    00C0: FA 0E D7 03 B9 44 9C 8D 6F 32 E6 3E C0 98 78 98  // .....D..o2.>..x.
    00D0: E4 93 55 AD FD 46 B6 16 6C 4E 69 9A 6B 9E E9 79  // ..U..F..lNi.k..y
    00E0: FB C0 21 28 21 4C 9A BB 9E 7E B2 CA 15 F4 39 12  // ..!(!L...~....9.
    00F0: 2F CE 28 7D F2 43 B5 15 5E 60 9F 10 06 0C B8 6E  // /.(}.C..^`.....n
    0100: 83 9E 86 8A 60 4A 83 A9 D4 41 E9 6A 27 05 62 40  // ....`J...A.j'.b@
    0110: 78 F8 BD 63 DE 44 AF 27 F8 27 FD 67 89 06 C5 C0  // x..c.D.'.'.g....
    0120: 04 AE 4C 4B 82 44 A3 53 C1 38 2B 4A 08 48 ED 36  // ..LK.D.S.8+J.H.6
    0130: EC CA AE C7 D9 4E B5 E1 E3 4E 15 CB 8F 04 4A DF  // .....N...N....J.
    0140: A9 58 EF FB C8 4D A3 9F 8D B6 BE 0F 83 70 1D B2  // .X...M.......p..
    0150: 04 DC 15 5D 50 4D A2 D8 5D 1B 4F 82 AC 11 8F 0A  // ...]PM..].O.....
    0160: 9E CA 15 F8 29 4A A7 16 EB AE 45 CA 63 6E 63 DB  // ....)J....E.cnc.
    0170: 4B CC A3 AD 42 48 BA 0C 50 58 AD 17 D3 D8 E2 36  // K...BH..PX.....6
    0180: F7 1B FC F4 39 4C 9E 9B CE A8 35 39 C3 1A 9C 9C  // ....9L....59....
    0190: C7 C4 09 9F 51 41 99 C4 53 A0 0A 4A 94 96 00 A8  // ....QA..S..J....
    01A0: 63 EF 86 95 FB 42 84 AB EA 59 0B F1 41 AA 00 A8  // c....B...Y..A...
    01B0: 63 EF 86 95 FB 42 84 AB EA 59 0B F1 41 AA 58 DC  // c....B...Y..A.X.
    01C0: AF D8 22 6E F8 42 99 66 36 FF 78 8C 9C AF CF 73  // .."n.B.f6.x....s
    01D0: D7 68 B2 FB DD 47 AC D1 21 8E F9 19 A5 2C 5E 1D  // .h...G..!....,^.
    01E0: 9C 62 BD F6 52 4F 8A 5F 93 96 E7 28 9B EC C1 50  // .b..RO._...(...P
    01F0: 59 3F BA 9C 76 4E B2 AA 83 4F DA 5E 07 C9 65 00  // Y?..vN...O.^..e.
    0200: 9B 59 30 86 71 4B B4 9C 0B 12 AF 56 07 80 8C 0B  // .Y0.qK.....V....
    0210: F2 20 4E ED 21 4D B3 DE 14 FC CB 27 CE 99 01 61  // . N.!M.....'...a
    0220: 38 67 4A 86 3A 47 B4 29 9A F3 2F 3C CC 06 7F EE  // 8gJ.:G.)../<....
    0230: 45 D0 BE 98 EB 4F BD 30 D6 76 37 7D CE F8 93 AA  // E....O.0.v7}....
    0240: F4 AB 2A A9 20 4D BA 11 21 8A 35 C2 18 C2 AA 9B  // ..*. M..!.5.....
    0250: DF 6C 34 F9 C2 43 A8 5F 28 63 86 A9 76 C4 A9 0B  // .l4..C._(c..v...
    0260: 09 B4 66 D2 03 4E BE 37 AD BD BC 85 63 FD 38 B4  // ..f..N.7....c.8.
    0270: 91 DA 47 8B 0A 4D AD 56 C7 28 A9 4C 7F 58 9C 7C  // ..G..M.V.(.L.X.|
    0280: 96 6E 42 8E 65 48 9D 6C 4F 80 05 2F 2C 0E C9 27  // .nB.eH.lO../,..'
    0290: 0D B0 DC CC 13 44 90 78 14 88 A0 0C B6 FE EC 9A  // .....D.x........
    02A0: 91 B8 9C 93 4B 47 A9 18 29 9F B2 65 93 6C 8A 8C  // ....KG..)..e.l..
    02B0: 3C 24 D0 BB A9 4A BE 17 CF 9B 58 31 30 EC 3D BE  // <$...J....X10.=.
    02C0: 20 33 92 49 CD 4F B8 6C 60 E5 E9 15 69 1E        //  3.I.O.l`...i.
