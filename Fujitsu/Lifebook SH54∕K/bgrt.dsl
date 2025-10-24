/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembly of bgrt.dat
 *
 * ACPI Data Table [BGRT]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "BGRT"    [Boot Graphics Resource Table]
[004h 0004 004h]                Table Length : 00000038
[008h 0008 001h]                    Revision : 00
[009h 0009 001h]                    Checksum : 41
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 01080000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 002h]                     Version : 0001
[026h 0038 001h]      Status (decoded below) : 00
                                   Displayed : 0
                          Orientation Offset : 0
[027h 0039 001h]                  Image Type : 00
[028h 0040 008h]               Image Address : 00000000CB521018
[030h 0048 004h]               Image OffsetX : 000001DE
[034h 0052 004h]               Image OffsetY : 0000008C

Raw Table Data: Length 56 (0x38)

    0000: 42 47 52 54 38 00 00 00 00 41 46 55 4A 20 20 20  // BGRT8....AFUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 08 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 01 00 00 00 18 10 52 CB 00 00 00 00  // ..........R.....
    0030: DE 01 00 00 8C 00 00 00                          // ........
