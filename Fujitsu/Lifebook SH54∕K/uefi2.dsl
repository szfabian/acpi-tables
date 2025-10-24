/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembly of uefi2.dat
 *
 * ACPI Data Table [UEFI]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "UEFI"    [UEFI Boot Optimization Table]
[004h 0004 004h]                Table Length : 0000003E
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : F1
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 01080000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 010h]             UUID Identifier : D29563E8-CFE1-4D41-8E54-DA4322FEDE5C
[034h 0052 002h]                 Data Offset : 0036

Raw Table Data: Length 62 (0x3E)

    0000: 55 45 46 49 3E 00 00 00 01 F1 46 55 4A 20 20 20  // UEFI>.....FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 08 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 E8 63 95 D2 E1 CF 41 4D 8E 54 DA 43  // .....c....AM.T.C
    0030: 22 FE DE 5C 36 00 00 B0 F7 DA 00 00 00 00        // "..\6.........
