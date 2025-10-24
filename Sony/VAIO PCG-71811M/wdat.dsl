/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembly of wdat.dat
 *
 * ACPI Data Table [WDAT]
 *
 * Format: [HexOffset DecimalOffset ByteLength]  FieldName : FieldValue (in hex)
 */

[000h 0000 004h]                   Signature : "WDAT"    [Watchdog Action Table]
[004h 0004 004h]                Table Length : 00000224
[008h 0008 001h]                    Revision : 01
[009h 0009 001h]                    Checksum : 19
[00Ah 0010 006h]                      Oem ID : "Sony"
[010h 0016 008h]                Oem Table ID : "VAIO"
[018h 0024 004h]                Oem Revision : 20120419
[01Ch 0028 004h]             Asl Compiler ID : "INTL"
[020h 0032 004h]       Asl Compiler Revision : 20061109

[024h 0036 004h]               Header Length : 00000020
[028h 0040 002h]                 PCI Segment : 00FF
[02Ah 0042 001h]                     PCI Bus : FF
[02Bh 0043 001h]                  PCI Device : FF
[02Ch 0044 001h]                PCI Function : FF
[02Dh 0045 003h]                    Reserved : 000000
[030h 0048 004h]                Timer Period : 00000258
[034h 0052 004h]                   Max Count : 000003FF
[038h 0056 004h]                   Min Count : 00000002
[03Ch 0060 001h]       Flags (decoded below) : 81
                                     Enabled : 1
                         Stopped When Asleep : 1
[03Dh 0061 003h]                    Reserved : 000000
[040h 0064 004h]        Watchdog Entry Count : 00000014

[044h 0068 001h]             Watchdog Action : 01
[045h 0069 001h]                 Instruction : 02
[046h 0070 002h]                    Reserved : 0000

[048h 0072 00Ch]             Register Region : [Generic Address Structure]
[048h 0072 001h]                    Space ID : 01 [SystemIO]
[049h 0073 001h]                   Bit Width : 10
[04Ah 0074 001h]                  Bit Offset : 00
[04Bh 0075 001h]        Encoded Access Width : 02 [Word Access:16]
[04Ch 0076 008h]                     Address : 0000000000000460

[054h 0084 004h]                       Value : 00000000
[058h 0088 004h]               Register Mask : 000003FF

[05Ch 0092 001h]             Watchdog Action : 04
[05Dh 0093 001h]                 Instruction : 01
[05Eh 0094 002h]                    Reserved : 0000

[060h 0096 00Ch]             Register Region : [Generic Address Structure]
[060h 0096 001h]                    Space ID : 01 [SystemIO]
[061h 0097 001h]                   Bit Width : 10
[062h 0098 001h]                  Bit Offset : 00
[063h 0099 001h]        Encoded Access Width : 02 [Word Access:16]
[064h 0100 008h]                     Address : 0000000000000460

[06Ch 0108 004h]                       Value : 00000000
[070h 0112 004h]               Register Mask : 000003FF

[074h 0116 001h]             Watchdog Action : 05
[075h 0117 001h]                 Instruction : 01
[076h 0118 002h]                    Reserved : 0000

[078h 0120 00Ch]             Register Region : [Generic Address Structure]
[078h 0120 001h]                    Space ID : 01 [SystemIO]
[079h 0121 001h]                   Bit Width : 10
[07Ah 0122 001h]                  Bit Offset : 00
[07Bh 0123 001h]        Encoded Access Width : 02 [Word Access:16]
[07Ch 0124 008h]                     Address : 0000000000000472

[084h 0132 004h]                       Value : 00000000
[088h 0136 004h]               Register Mask : 000003FF

[08Ch 0140 001h]             Watchdog Action : 06
[08Dh 0141 001h]                 Instruction : 83
[08Eh 0142 002h]                    Reserved : 0000

[090h 0144 00Ch]             Register Region : [Generic Address Structure]
[090h 0144 001h]                    Space ID : 01 [SystemIO]
[091h 0145 001h]                   Bit Width : 10
[092h 0146 001h]                  Bit Offset : 00
[093h 0147 001h]        Encoded Access Width : 02 [Word Access:16]
[094h 0148 008h]                     Address : 0000000000000472

[09Ch 0156 004h]                       Value : 00000000
[0A0h 0160 004h]               Register Mask : 000003FF

[0A4h 0164 001h]             Watchdog Action : 08
[0A5h 0165 001h]                 Instruction : 00
[0A6h 0166 002h]                    Reserved : 0000

[0A8h 0168 00Ch]             Register Region : [Generic Address Structure]
[0A8h 0168 001h]                    Space ID : 01 [SystemIO]
[0A9h 0169 001h]                   Bit Width : 10
[0AAh 0170 001h]                  Bit Offset : 0B
[0ABh 0171 001h]        Encoded Access Width : 02 [Word Access:16]
[0ACh 0172 008h]                     Address : 0000000000000468

[0B4h 0180 004h]                       Value : 00000000
[0B8h 0184 004h]               Register Mask : 00000001

[0BCh 0188 001h]             Watchdog Action : 09
[0BDh 0189 001h]                 Instruction : 82
[0BEh 0190 002h]                    Reserved : 0000

[0C0h 0192 00Ch]             Register Region : [Generic Address Structure]
[0C0h 0192 001h]                    Space ID : 01 [SystemIO]
[0C1h 0193 001h]                   Bit Width : 10
[0C2h 0194 001h]                  Bit Offset : 00
[0C3h 0195 001h]        Encoded Access Width : 02 [Word Access:16]
[0C4h 0196 008h]                     Address : 0000000000000468

[0CCh 0204 004h]                       Value : 00000000
[0D0h 0208 004h]               Register Mask : 00000800

[0D4h 0212 001h]             Watchdog Action : 09
[0D5h 0213 001h]                 Instruction : 02
[0D6h 0214 002h]                    Reserved : 0000

[0D8h 0216 00Ch]             Register Region : [Generic Address Structure]
[0D8h 0216 001h]                    Space ID : 01 [SystemIO]
[0D9h 0217 001h]                   Bit Width : 08
[0DAh 0218 001h]                  Bit Offset : 00
[0DBh 0219 001h]        Encoded Access Width : 01 [Byte Access:8]
[0DCh 0220 008h]                     Address : 0000000000000072

[0E4h 0228 004h]                       Value : 00000045
[0E8h 0232 004h]               Register Mask : 000000FF

[0ECh 0236 001h]             Watchdog Action : 09
[0EDh 0237 001h]                 Instruction : 82
[0EEh 0238 002h]                    Reserved : 0000

[0F0h 0240 00Ch]             Register Region : [Generic Address Structure]
[0F0h 0240 001h]                    Space ID : 01 [SystemIO]
[0F1h 0241 001h]                   Bit Width : 08
[0F2h 0242 001h]                  Bit Offset : 00
[0F3h 0243 001h]        Encoded Access Width : 01 [Byte Access:8]
[0F4h 0244 008h]                     Address : 0000000000000073

[0FCh 0252 004h]                       Value : 00000001
[100h 0256 004h]               Register Mask : 00000001

[104h 0260 001h]             Watchdog Action : 0A
[105h 0261 001h]                 Instruction : 00
[106h 0262 002h]                    Reserved : 0000

[108h 0264 00Ch]             Register Region : [Generic Address Structure]
[108h 0264 001h]                    Space ID : 01 [SystemIO]
[109h 0265 001h]                   Bit Width : 10
[10Ah 0266 001h]                  Bit Offset : 0B
[10Bh 0267 001h]        Encoded Access Width : 02 [Word Access:16]
[10Ch 0268 008h]                     Address : 0000000000000468

[114h 0276 004h]                       Value : 00000001
[118h 0280 004h]               Register Mask : 00000001

[11Ch 0284 001h]             Watchdog Action : 0B
[11Dh 0285 001h]                 Instruction : 82
[11Eh 0286 002h]                    Reserved : 0000

[120h 0288 00Ch]             Register Region : [Generic Address Structure]
[120h 0288 001h]                    Space ID : 01 [SystemIO]
[121h 0289 001h]                   Bit Width : 10
[122h 0290 001h]                  Bit Offset : 00
[123h 0291 001h]        Encoded Access Width : 02 [Word Access:16]
[124h 0292 008h]                     Address : 0000000000000468

[12Ch 0300 004h]                       Value : 00000800
[130h 0304 004h]               Register Mask : 00000800

[134h 0308 001h]             Watchdog Action : 0B
[135h 0309 001h]                 Instruction : 02
[136h 0310 002h]                    Reserved : 0000

[138h 0312 00Ch]             Register Region : [Generic Address Structure]
[138h 0312 001h]                    Space ID : 01 [SystemIO]
[139h 0313 001h]                   Bit Width : 08
[13Ah 0314 001h]                  Bit Offset : 00
[13Bh 0315 001h]        Encoded Access Width : 01 [Byte Access:8]
[13Ch 0316 008h]                     Address : 0000000000000072

[144h 0324 004h]                       Value : 00000045
[148h 0328 004h]               Register Mask : 000000FF

[14Ch 0332 001h]             Watchdog Action : 0B
[14Dh 0333 001h]                 Instruction : 82
[14Eh 0334 002h]                    Reserved : 0000

[150h 0336 00Ch]             Register Region : [Generic Address Structure]
[150h 0336 001h]                    Space ID : 01 [SystemIO]
[151h 0337 001h]                   Bit Width : 08
[152h 0338 001h]                  Bit Offset : 00
[153h 0339 001h]        Encoded Access Width : 01 [Byte Access:8]
[154h 0340 008h]                     Address : 0000000000000073

[15Ch 0348 004h]                       Value : 00000000
[160h 0352 004h]               Register Mask : 00000001

[164h 0356 001h]             Watchdog Action : 10
[165h 0357 001h]                 Instruction : 00
[166h 0358 002h]                    Reserved : 0000

[168h 0360 00Ch]             Register Region : [Generic Address Structure]
[168h 0360 001h]                    Space ID : 01 [SystemIO]
[169h 0361 001h]                   Bit Width : 08
[16Ah 0362 001h]                  Bit Offset : 04
[16Bh 0363 001h]        Encoded Access Width : 01 [Byte Access:8]
[16Ch 0364 008h]                     Address : 000000000000046A

[174h 0372 004h]                       Value : 00000000
[178h 0376 004h]               Register Mask : 00000003

[17Ch 0380 001h]             Watchdog Action : 11
[17Dh 0381 001h]                 Instruction : 82
[17Eh 0382 002h]                    Reserved : 0000

[180h 0384 00Ch]             Register Region : [Generic Address Structure]
[180h 0384 001h]                    Space ID : 01 [SystemIO]
[181h 0385 001h]                   Bit Width : 10
[182h 0386 001h]                  Bit Offset : 00
[183h 0387 001h]        Encoded Access Width : 02 [Word Access:16]
[184h 0388 008h]                     Address : 000000000000046A

[18Ch 0396 004h]                       Value : 00000000
[190h 0400 004h]               Register Mask : 00000030

[194h 0404 001h]             Watchdog Action : 12
[195h 0405 001h]                 Instruction : 00
[196h 0406 002h]                    Reserved : 0000

[198h 0408 00Ch]             Register Region : [Generic Address Structure]
[198h 0408 001h]                    Space ID : 01 [SystemIO]
[199h 0409 001h]                   Bit Width : 08
[19Ah 0410 001h]                  Bit Offset : 04
[19Bh 0411 001h]        Encoded Access Width : 01 [Byte Access:8]
[19Ch 0412 008h]                     Address : 000000000000046A

[1A4h 0420 004h]                       Value : 00000001
[1A8h 0424 004h]               Register Mask : 00000003

[1ACh 0428 001h]             Watchdog Action : 13
[1ADh 0429 001h]                 Instruction : 82
[1AEh 0430 002h]                    Reserved : 0000

[1B0h 0432 00Ch]             Register Region : [Generic Address Structure]
[1B0h 0432 001h]                    Space ID : 01 [SystemIO]
[1B1h 0433 001h]                   Bit Width : 10
[1B2h 0434 001h]                  Bit Offset : 00
[1B3h 0435 001h]        Encoded Access Width : 02 [Word Access:16]
[1B4h 0436 008h]                     Address : 000000000000046A

[1BCh 0444 004h]                       Value : 00000010
[1C0h 0448 004h]               Register Mask : 00000030

[1C4h 0452 001h]             Watchdog Action : 20
[1C5h 0453 001h]                 Instruction : 02
[1C6h 0454 002h]                    Reserved : 0000

[1C8h 0456 00Ch]             Register Region : [Generic Address Structure]
[1C8h 0456 001h]                    Space ID : 01 [SystemIO]
[1C9h 0457 001h]                   Bit Width : 08
[1CAh 0458 001h]                  Bit Offset : 00
[1CBh 0459 001h]        Encoded Access Width : 01 [Byte Access:8]
[1CCh 0460 008h]                     Address : 0000000000000072

[1D4h 0468 004h]                       Value : 00000045
[1D8h 0472 004h]               Register Mask : 000000FF

[1DCh 0476 001h]             Watchdog Action : 20
[1DDh 0477 001h]                 Instruction : 00
[1DEh 0478 002h]                    Reserved : 0000

[1E0h 0480 00Ch]             Register Region : [Generic Address Structure]
[1E0h 0480 001h]                    Space ID : 01 [SystemIO]
[1E1h 0481 001h]                   Bit Width : 08
[1E2h 0482 001h]                  Bit Offset : 00
[1E3h 0483 001h]        Encoded Access Width : 01 [Byte Access:8]
[1E4h 0484 008h]                     Address : 0000000000000073

[1ECh 0492 004h]                       Value : 00000001
[1F0h 0496 004h]               Register Mask : 00000001

[1F4h 0500 001h]             Watchdog Action : 21
[1F5h 0501 001h]                 Instruction : 02
[1F6h 0502 002h]                    Reserved : 0000

[1F8h 0504 00Ch]             Register Region : [Generic Address Structure]
[1F8h 0504 001h]                    Space ID : 01 [SystemIO]
[1F9h 0505 001h]                   Bit Width : 08
[1FAh 0506 001h]                  Bit Offset : 00
[1FBh 0507 001h]        Encoded Access Width : 01 [Byte Access:8]
[1FCh 0508 008h]                     Address : 0000000000000072

[204h 0516 004h]                       Value : 00000045
[208h 0520 004h]               Register Mask : 000000FF

[20Ch 0524 001h]             Watchdog Action : 21
[20Dh 0525 001h]                 Instruction : 82
[20Eh 0526 002h]                    Reserved : 0000

[210h 0528 00Ch]             Register Region : [Generic Address Structure]
[210h 0528 001h]                    Space ID : 01 [SystemIO]
[211h 0529 001h]                   Bit Width : 08
[212h 0530 001h]                  Bit Offset : 00
[213h 0531 001h]        Encoded Access Width : 01 [Byte Access:8]
[214h 0532 008h]                     Address : 0000000000000073

[21Ch 0540 004h]                       Value : 00000000
[220h 0544 004h]               Register Mask : 00000001

Raw Table Data: Length 548 (0x224)

    0000: 57 44 41 54 24 02 00 00 01 19 53 6F 6E 79 00 00  // WDAT$.....Sony..
    0010: 56 41 49 4F 00 00 00 00 19 04 12 20 49 4E 54 4C  // VAIO....... INTL
    0020: 09 11 06 20 20 00 00 00 FF 00 FF FF FF 00 00 00  // ...  ...........
    0030: 58 02 00 00 FF 03 00 00 02 00 00 00 81 00 00 00  // X...............
    0040: 14 00 00 00 01 02 00 00 01 10 00 02 60 04 00 00  // ............`...
    0050: 00 00 00 00 00 00 00 00 FF 03 00 00 04 01 00 00  // ................
    0060: 01 10 00 02 60 04 00 00 00 00 00 00 00 00 00 00  // ....`...........
    0070: FF 03 00 00 05 01 00 00 01 10 00 02 72 04 00 00  // ............r...
    0080: 00 00 00 00 00 00 00 00 FF 03 00 00 06 83 00 00  // ................
    0090: 01 10 00 02 72 04 00 00 00 00 00 00 00 00 00 00  // ....r...........
    00A0: FF 03 00 00 08 00 00 00 01 10 0B 02 68 04 00 00  // ............h...
    00B0: 00 00 00 00 00 00 00 00 01 00 00 00 09 82 00 00  // ................
    00C0: 01 10 00 02 68 04 00 00 00 00 00 00 00 00 00 00  // ....h...........
    00D0: 00 08 00 00 09 02 00 00 01 08 00 01 72 00 00 00  // ............r...
    00E0: 00 00 00 00 45 00 00 00 FF 00 00 00 09 82 00 00  // ....E...........
    00F0: 01 08 00 01 73 00 00 00 00 00 00 00 01 00 00 00  // ....s...........
    0100: 01 00 00 00 0A 00 00 00 01 10 0B 02 68 04 00 00  // ............h...
    0110: 00 00 00 00 01 00 00 00 01 00 00 00 0B 82 00 00  // ................
    0120: 01 10 00 02 68 04 00 00 00 00 00 00 00 08 00 00  // ....h...........
    0130: 00 08 00 00 0B 02 00 00 01 08 00 01 72 00 00 00  // ............r...
    0140: 00 00 00 00 45 00 00 00 FF 00 00 00 0B 82 00 00  // ....E...........
    0150: 01 08 00 01 73 00 00 00 00 00 00 00 00 00 00 00  // ....s...........
    0160: 01 00 00 00 10 00 00 00 01 08 04 01 6A 04 00 00  // ............j...
    0170: 00 00 00 00 00 00 00 00 03 00 00 00 11 82 00 00  // ................
    0180: 01 10 00 02 6A 04 00 00 00 00 00 00 00 00 00 00  // ....j...........
    0190: 30 00 00 00 12 00 00 00 01 08 04 01 6A 04 00 00  // 0...........j...
    01A0: 00 00 00 00 01 00 00 00 03 00 00 00 13 82 00 00  // ................
    01B0: 01 10 00 02 6A 04 00 00 00 00 00 00 10 00 00 00  // ....j...........
    01C0: 30 00 00 00 20 02 00 00 01 08 00 01 72 00 00 00  // 0... .......r...
    01D0: 00 00 00 00 45 00 00 00 FF 00 00 00 20 00 00 00  // ....E....... ...
    01E0: 01 08 00 01 73 00 00 00 00 00 00 00 01 00 00 00  // ....s...........
    01F0: 01 00 00 00 21 02 00 00 01 08 00 01 72 00 00 00  // ....!.......r...
    0200: 00 00 00 00 45 00 00 00 FF 00 00 00 21 82 00 00  // ....E.......!...
    0210: 01 08 00 01 73 00 00 00 00 00 00 00 00 00 00 00  // ....s...........
    0220: 01 00 00 00                                      // ....
