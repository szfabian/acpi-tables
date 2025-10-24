/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembly of dbg2.dat, Sun Mar 10 15:29:38 2024
 *
 * ACPI Data Table [DBG2]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "DBG2"    [Debug Port Table type 2]
[004h 0004 004h]                Table Length : 00000061
[008h 0008 001h]                    Revision : 00
[009h 0009 001h]                    Checksum : BD
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 011D0000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 004h]                 Info Offset : 0000002C
[028h 0040 004h]                  Info Count : 00000001

[02Ch 0044 001h]                    Revision : 00
[02Dh 0045 002h]                      Length : 0035
[02Fh 0047 001h]              Register Count : 01
[030h 0048 002h]             Namepath Length : 000F
[032h 0050 002h]             Namepath Offset : 0026
[034h 0052 002h]             OEM Data Length : 0000 [Optional field not present]
[036h 0054 002h]             OEM Data Offset : 0000 [Optional field not present]
[038h 0056 002h]                   Port Type : 8000
[03Ah 0058 002h]                Port Subtype : 0000
[03Ch 0060 002h]                    Reserved : 0000
[03Eh 0062 002h]         Base Address Offset : 0016
[040h 0064 002h]         Address Size Offset : 0022

[042h 0066 00Ch]       Base Address Register : [Generic Address Structure]
[042h 0066 001h]                    Space ID : 00 [SystemMemory]
[043h 0067 001h]                   Bit Width : 08
[044h 0068 001h]                  Bit Offset : 00
[045h 0069 001h]        Encoded Access Width : 00 [Undefined/Legacy]
[046h 0070 008h]                     Address : 00000000FE030000

[04Eh 0078 004h]                Address Size : 00000020

[052h 0082 00Fh]                    Namepath : "\_SB.PCI0.UA00"

Raw Table Data: Length 97 (0x61)

    0000: 44 42 47 32 61 00 00 00 00 BD 46 55 4A 20 20 20  // DBG2a.....FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 1D 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 2C 00 00 00 01 00 00 00 00 35 00 01  // ....,........5..
    0030: 0F 00 26 00 00 00 00 00 00 80 00 00 00 00 16 00  // ..&.............
    0040: 22 00 00 08 00 00 00 00 03 FE 00 00 00 00 20 00  // "............. .
    0050: 00 00 5C 5F 53 42 2E 50 43 49 30 2E 55 41 30 30  // ..\_SB.PCI0.UA00
    0060: 00                                               // .
