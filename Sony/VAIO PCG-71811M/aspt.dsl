/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembly of aspt.dat
 *
 * ACPI Data Table [ASPT]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "ASPT"    [AMD Secure Processor Table]
[004h 0004 004h]                Table Length : 00000034
[008h 0008 001h]                    Revision : 07
[009h 0009 001h]                    Checksum : EF
[00Ah 0010 006h]                      Oem ID : "Sony"
[010h 0016 008h]                Oem Table ID : "VAIO"
[018h 0024 004h]                Oem Revision : 20120419
[01Ch 0028 004h]             Asl Compiler ID : "INTL"
[020h 0032 004h]       Asl Compiler Revision : 20061109

[024h 0036 004h]         Number of Subtables : 00000000

[028h 0040 002h]                        Type : 0000 [ASPT Global Registers]
[02Ah 0042 002h]                      Length : 0000
Invalid zero length subtable

Raw Table Data: Length 52 (0x34)

    0000: 41 53 50 54 34 00 00 00 07 EF 53 6F 6E 79 00 00  // ASPT4.....Sony..
    0010: 56 41 49 4F 00 00 00 00 19 04 12 20 49 4E 54 4C  // VAIO....... INTL
    0020: 09 11 06 20 00 00 00 00 00 00 00 00 00 00 00 00  // ... ............
    0030: 00 00 00 00                                      // ....
