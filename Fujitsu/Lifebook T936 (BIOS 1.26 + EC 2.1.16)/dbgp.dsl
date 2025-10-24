/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembly of dbgp.dat
 *
 * ACPI Data Table [DBGP]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "DBGP"    [Debug Port Table]
[004h 0004 004h]                Table Length : 00000034
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : 5F
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 011A0000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 001h]              Interface Type : 00
[025h 0037 003h]                    Reserved : 49FF45

[028h 0040 00Ch]         Debug Port Register : [Generic Address Structure]
[028h 0040 001h]                    Space ID : 00 [SystemMemory]
[029h 0041 001h]                   Bit Width : 08
[02Ah 0042 001h]                  Bit Offset : 00
[02Bh 0043 001h]        Encoded Access Width : 00 [Undefined/Legacy]
[02Ch 0044 008h]                     Address : 00000000FE030000


Raw Table Data: Length 52 (0x34)

    0000: 44 42 47 50 34 00 00 00 01 5F 46 55 4A 20 20 20  // DBGP4...._FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 1A 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 00 45 FF 49 00 08 00 00 00 00 03 FE  // .....E.I........
    0030: 00 00 00 00                                      // ....
