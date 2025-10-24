/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembly of dmar.dat, Sun Mar 10 15:29:38 2024
 *
 * ACPI Data Table [DMAR]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "DMAR"    [DMA Remapping Table]
[004h 0004 004h]                Table Length : 000000F0
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : CC
[00Ah 0010 006h]                      Oem ID : "FUJ   "
[010h 0016 008h]                Oem Table ID : "PC      "
[018h 0024 004h]                Oem Revision : 011D0000
[01Ch 0028 004h]             Asl Compiler ID : "FUJ "
[020h 0032 004h]       Asl Compiler Revision : 00000001

[024h 0036 001h]          Host Address Width : 26
[025h 0037 001h]                       Flags : 01
[026h 0038 00Ah]                    Reserved : 00 00 00 00 00 00 00 00 00 00

[030h 0048 002h]               Subtable Type : 0000 [Hardware Unit Definition]
[032h 0050 002h]                      Length : 0018

[034h 0052 001h]                       Flags : 00
[035h 0053 001h]                    Reserved : 00
[036h 0054 002h]          PCI Segment Number : 0000
[038h 0056 008h]       Register Base Address : 00000000FED90000

[040h 0064 001h]           Device Scope Type : 01 [PCI Endpoint Device]
[041h 0065 001h]                Entry Length : 08
[042h 0066 002h]                    Reserved : 0000
[044h 0068 001h]              Enumeration ID : 00
[045h 0069 001h]              PCI Bus Number : 00

[046h 0070 002h]                    PCI Path : 02,00


[048h 0072 002h]               Subtable Type : 0000 [Hardware Unit Definition]
[04Ah 0074 002h]                      Length : 0030

[04Ch 0076 001h]                       Flags : 01
[04Dh 0077 001h]                    Reserved : 00
[04Eh 0078 002h]          PCI Segment Number : 0000
[050h 0080 008h]       Register Base Address : 00000000FED91000

[058h 0088 001h]           Device Scope Type : 03 [IOAPIC Device]
[059h 0089 001h]                Entry Length : 08
[05Ah 0090 002h]                    Reserved : 0000
[05Ch 0092 001h]              Enumeration ID : 02
[05Dh 0093 001h]              PCI Bus Number : F0

[05Eh 0094 002h]                    PCI Path : 1F,00


[060h 0096 001h]           Device Scope Type : 04 [Message-capable HPET Device]
[061h 0097 001h]                Entry Length : 08
[062h 0098 002h]                    Reserved : 0000
[064h 0100 001h]              Enumeration ID : 00
[065h 0101 001h]              PCI Bus Number : 00

[066h 0102 002h]                    PCI Path : 1F,00


[068h 0104 001h]           Device Scope Type : 05 [Namespace Device]
[069h 0105 001h]                Entry Length : 08
[06Ah 0106 002h]                    Reserved : 0000
[06Ch 0108 001h]              Enumeration ID : 01
[06Dh 0109 001h]              PCI Bus Number : 00

[06Eh 0110 002h]                    PCI Path : 15,00


[070h 0112 001h]           Device Scope Type : 05 [Namespace Device]
[071h 0113 001h]                Entry Length : 08
[072h 0114 002h]                    Reserved : 0000
[074h 0116 001h]              Enumeration ID : 02
[075h 0117 001h]              PCI Bus Number : 00

[076h 0118 002h]                    PCI Path : 15,01


[078h 0120 002h]               Subtable Type : 0001 [Reserved Memory Region]
[07Ah 0122 002h]                      Length : 0020

[07Ch 0124 002h]                    Reserved : 0000
[07Eh 0126 002h]          PCI Segment Number : 0000
[080h 0128 008h]                Base Address : 000000008D4B2000
[088h 0136 008h]         End Address (limit) : 000000008D4D1FFF

[090h 0144 001h]           Device Scope Type : 01 [PCI Endpoint Device]
[091h 0145 001h]                Entry Length : 08
[092h 0146 002h]                    Reserved : 0000
[094h 0148 001h]              Enumeration ID : 00
[095h 0149 001h]              PCI Bus Number : 00

[096h 0150 002h]                    PCI Path : 14,00


[098h 0152 002h]               Subtable Type : 0001 [Reserved Memory Region]
[09Ah 0154 002h]                      Length : 0020

[09Ch 0156 002h]                    Reserved : 0000
[09Eh 0158 002h]          PCI Segment Number : 0000
[0A0h 0160 008h]                Base Address : 0000000098800000
[0A8h 0168 008h]         End Address (limit) : 000000009CFFFFFF

[0B0h 0176 001h]           Device Scope Type : 01 [PCI Endpoint Device]
[0B1h 0177 001h]                Entry Length : 08
[0B2h 0178 002h]                    Reserved : 0000
[0B4h 0180 001h]              Enumeration ID : 00
[0B5h 0181 001h]              PCI Bus Number : 00

[0B6h 0182 002h]                    PCI Path : 02,00


[0B8h 0184 002h]               Subtable Type : 0004 [ACPI Namespace Device Declaration]
[0BAh 0186 002h]                      Length : 001C

[0BCh 0188 003h]                    Reserved : 000000
[0BFh 0191 001h]               Device Number : 01
[0C0h 0192 00Fh]                 Device Name : "\_SB.PCI0.I2C0"

[0D4h 0212 002h]               Subtable Type : 0004 [ACPI Namespace Device Declaration]
[0D6h 0214 002h]                      Length : 001C

[0D8h 0216 003h]                    Reserved : 000000
[0DBh 0219 001h]               Device Number : 02
[0DCh 0220 00Fh]                 Device Name : "\_SB.PCI0.I2C1"

Raw Table Data: Length 240 (0xF0)

    0000: 44 4D 41 52 F0 00 00 00 01 CC 46 55 4A 20 20 20  // DMAR......FUJ   
    0010: 50 43 20 20 20 20 20 20 00 00 1D 01 46 55 4A 20  // PC      ....FUJ 
    0020: 01 00 00 00 26 01 00 00 00 00 00 00 00 00 00 00  // ....&...........
    0030: 00 00 18 00 00 00 00 00 00 00 D9 FE 00 00 00 00  // ................
    0040: 01 08 00 00 00 00 02 00 00 00 30 00 01 00 00 00  // ..........0.....
    0050: 00 10 D9 FE 00 00 00 00 03 08 00 00 02 F0 1F 00  // ................
    0060: 04 08 00 00 00 00 1F 00 05 08 00 00 01 00 15 00  // ................
    0070: 05 08 00 00 02 00 15 01 01 00 20 00 00 00 00 00  // .......... .....
    0080: 00 20 4B 8D 00 00 00 00 FF 1F 4D 8D 00 00 00 00  // . K.......M.....
    0090: 01 08 00 00 00 00 14 00 01 00 20 00 00 00 00 00  // .......... .....
    00A0: 00 00 80 98 00 00 00 00 FF FF FF 9C 00 00 00 00  // ................
    00B0: 01 08 00 00 00 00 02 00 04 00 1C 00 00 00 00 01  // ................
    00C0: 5C 5F 53 42 2E 50 43 49 30 2E 49 32 43 30 00 00  // \_SB.PCI0.I2C0..
    00D0: 00 00 00 00 04 00 1C 00 00 00 00 02 5C 5F 53 42  // ............\_SB
    00E0: 2E 50 43 49 30 2E 49 32 43 31 00 00 00 00 00 00  // .PCI0.I2C1......
