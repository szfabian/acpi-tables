/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembly of fpdt.dat
 *
 * ACPI Data Table [FPDT]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "FPDT"    [Firmware Performance Data Table]
[004h 0004 004h]                Table Length : 00000064
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : 9A
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 01080000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001


[024h 0036 002h]               Subtable Type : 0000
[026h 0038 001h]                      Length : 10
[027h 0039 001h]                    Revision : 01
[028h 0040 004h]                    Reserved : 00000000
[02Ch 0044 008h]    FPDT Boot Record Address : 00000000DA159298

[034h 0052 002h]               Subtable Type : 0001
[036h 0054 001h]                      Length : 10
[037h 0055 001h]                    Revision : 01
[038h 0056 004h]                    Reserved : 00000000
[03Ch 0060 008h]         S3PT Record Address : 00000000DA159218

[044h 0068 002h]               Subtable Type : 3000
[046h 0070 001h]                      Length : 10
[047h 0071 001h]                    Revision : 01

**** Unknown FPDT subtable type 0x3000


[054h 0084 002h]               Subtable Type : 3001
[056h 0086 001h]                      Length : 10
[057h 0087 001h]                    Revision : 01

**** Unknown FPDT subtable type 0x3001


Raw Table Data: Length 100 (0x64)

    0000: 46 50 44 54 64 00 00 00 01 9A 46 55 4A 20 20 20  // FPDTd.....FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 08 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 00 00 10 01 00 00 00 00 98 92 15 DA  // ................
    0030: 00 00 00 00 01 00 10 01 00 00 00 00 18 92 15 DA  // ................
    0040: 00 00 00 00 00 30 10 01 00 00 00 00 18 B0 F4 D9  // .....0..........
    0050: 00 00 00 00 01 30 10 01 00 00 00 00 18 60 EE D9  // .....0.......`..
    0060: 00 00 00 00                                      // ....
