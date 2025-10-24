/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembly of mcfg.dat
 *
 * ACPI Data Table [MCFG]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "MCFG"    [Memory Mapped Configuration Table]
[004h 0004 004h]                Table Length : 0000003C
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : 29
[00Ah 0010 006h]                      Oem ID : "Sony"
[010h 0016 008h]                Oem Table ID : "VAIO"
[018h 0024 004h]                Oem Revision : 20120419
[01Ch 0028 004h]             Asl Compiler ID : "INTL"
[020h 0032 004h]       Asl Compiler Revision : 20061109

[024h 0036 008h]                    Reserved : 0000000000000000

[02Ch 0044 008h]                Base Address : 00000000E0000000
[034h 0052 002h]        Segment Group Number : 0000
[036h 0054 001h]            Start Bus Number : 00
[037h 0055 001h]              End Bus Number : FF
[038h 0056 004h]                    Reserved : 00000000

Raw Table Data: Length 60 (0x3C)

    0000: 4D 43 46 47 3C 00 00 00 01 29 53 6F 6E 79 00 00  // MCFG<....)Sony..
    0010: 56 41 49 4F 00 00 00 00 19 04 12 20 49 4E 54 4C  // VAIO....... INTL
    0020: 09 11 06 20 00 00 00 00 00 00 00 00 00 00 00 E0  // ... ............
    0030: 00 00 00 00 00 00 00 FF 00 00 00 00              // ............
