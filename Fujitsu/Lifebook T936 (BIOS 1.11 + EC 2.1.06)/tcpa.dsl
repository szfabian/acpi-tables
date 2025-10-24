/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembly of tcpa.dat
 *
 * ACPI Data Table [TCPA]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "TCPA"    [Trusted Computing Platform Alliance Table]
[004h 0004 004h]                Table Length : 00000032
[008h 0008 001h]                    Revision : 02
[009h 0009 001h]                    Checksum : 8C
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 010B0000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 002h]              Platform Class : 0000
[026h 0038 004h]        Min Event Log Length : 00010000
[02Ah 0042 008h]           Event Log Address : 0000000097F6E000

Raw Table Data: Length 50 (0x32)

    0000: 54 43 50 41 32 00 00 00 02 8C 46 55 4A 20 20 20  // TCPA2.....FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 0B 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 00 00 00 00 01 00 00 E0 F6 97 00 00  // ................
    0030: 00 00                                            // ..
