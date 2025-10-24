/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembly of boot.dat
 *
 * ACPI Data Table [BOOT]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "BOOT"    [Simple Boot Flag Table]
[004h 0004 004h]                Table Length : 00000028
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : C1
[00Ah 0010 006h]                      Oem ID : "Sony"
[010h 0016 008h]                Oem Table ID : "VAIO"
[018h 0024 004h]                Oem Revision : 20120419
[01Ch 0028 004h]             Asl Compiler ID : "INTL"
[020h 0032 004h]       Asl Compiler Revision : 20061109

[024h 0036 001h]         Boot Register Index : 44
[025h 0037 003h]                    Reserved : 000000

Raw Table Data: Length 40 (0x28)

    0000: 42 4F 4F 54 28 00 00 00 01 C1 53 6F 6E 79 00 00  // BOOT(.....Sony..
    0010: 56 41 49 4F 00 00 00 00 19 04 12 20 49 4E 54 4C  // VAIO....... INTL
    0020: 09 11 06 20 44 00 00 00                          // ... D...
