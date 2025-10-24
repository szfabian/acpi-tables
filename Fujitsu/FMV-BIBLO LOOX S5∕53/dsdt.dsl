/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of dsdt.dat
 *
 * Original Table Header:
 *     Signature        "DSDT"
 *     Length           0x00002D7C (11644)
 *     Revision         0x01 **** 32-bit table (V1), no 64-bit math support
 *     Checksum         0x62
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "NYX     "
 *     OEM Revision     0x01070000 (17235968)
 *     Compiler ID      "MSFT"
 *     Compiler Version 0x01000007 (16777223)
 */
DefinitionBlock ("", "DSDT", 1, "FUJ   ", "NYX     ", 0x01070000)
{
    Name (BIDT, Buffer (0x10)
    {
        /* 0000 */  0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
        /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00   // ........
    })
    Name (BDCT, Package (0x02)
    {
        0x0708, 
        0x0E10
    })
    Name (BMNT, Package (0x02)
    {
        "CP067721-XX / CP067723-XX", 
        "CP067726-XX / CP067728-XX"
    })
    Name (RGSI, 0x1D)
    Scope (_PR)
    {
        Processor (CPU0, 0x00, 0x0000FF10, 0x06){}
    }

    Scope (_SB)
    {
        OperationRegion (PSIO, SystemIO, 0x0000FE00, 0x02)
        OperationRegion (PSBF, SystemMemory, 0x06FEFF2C, 0x90)
        OperationRegion (OEMT, SystemMemory, 0x06FEFEEC, 0x0010)
        OperationRegion (BLCT, SystemMemory, 0x06FEFEFC, 0x0030)
        OperationRegion (VDEX, SystemMemory, 0x06FEFEDC, 0x0010)
        OperationRegion (PO80, SystemIO, 0x80, 0x01)
        Scope (\)
        {
            Field (\_SB.PSIO, ByteAcc, NoLock, Preserve)
            {
                SSMI,   8
            }

            Field (\_SB.PSBF, ByteAcc, NoLock, Preserve)
            {
                CMD,    8, 
                DVID,   32, 
                DATA,   32
            }

            Field (\_SB.OEMT, ByteAcc, NoLock, Preserve)
            {
                IRQF,   16, 
                SPAF,   2, 
                SPBF,   2, 
                PPF,    3, 
                Offset (0x03), 
                SIDF,   2, 
                FDCF,   1, 
                PS2F,   1, 
                IMTF,   1, 
                Offset (0x04), 
                WAPB,   1
            }

            Field (\_SB.BLCT, ByteAcc, NoLock, Preserve)
            {
                BLLM,   8, 
                BHKF,   1, 
                    ,   1, 
                VHKF,   1, 
                MHKF,   1, 
                Offset (0x02), 
                BLLT,   64, 
                VOLM,   8, 
                VOLT,   136
            }

            Field (\_SB.BLCT, ByteAcc, NoLock, Preserve)
            {
                Offset (0x01), 
                AHKF,   8
            }

            Field (\_SB.VDEX, ByteAcc, NoLock, Preserve)
            {
                CLCD,   1, 
                CCRT,   1, 
                CTV,    1, 
                ALCD,   1, 
                ACRT,   1, 
                ATV,    1, 
                Offset (0x01), 
                PNLT,   8
            }

            Field (\_SB.PO80, ByteAcc, NoLock, Preserve)
            {
                IO80,   8
            }
        }

        Device (PCI0)
        {
            Name (_HID, EisaId ("PNP0A03") /* PCI Bus */)  // _HID: Hardware ID
            Name (_ADR, 0x00)  // _ADR: Address
            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x09, 
                0x03
            })
            Name (_PRT, Package (0x05)  // _PRT: PCI Routing Table
            {
                Package (0x04)
                {
                    0x0002FFFF, 
                    0x00, 
                    \_SB.PCI0.EIO.LNKU, 
                    0x00
                }, 

                Package (0x04)
                {
                    0x0004FFFF, 
                    0x00, 
                    \_SB.PCI0.EIO.LNKH, 
                    0x00
                }, 

                Package (0x04)
                {
                    0x000CFFFF, 
                    0x00, 
                    \_SB.PCI0.EIO.LNKA, 
                    0x00
                }, 

                Package (0x04)
                {
                    0x0014FFFF, 
                    0x00, 
                    \_SB.PCI0.EIO.LNKD, 
                    0x00
                }, 

                Package (0x04)
                {
                    0x0012FFFF, 
                    0x00, 
                    \_SB.PCI0.EIO.LNKE, 
                    0x00
                }
            })
            OperationRegion (REGS, PCI_Config, 0x48, 0x18)
            Field (REGS, DWordAcc, NoLock, Preserve)
            {
                Offset (0x02), 
                TOMX,   16
            }

            Field (REGS, DWordAcc, NoLock, Preserve)
            {
                Offset (0x12), 
                PA14,   32
            }

            Field (REGS, DWordAcc, NoLock, Preserve)
            {
                Offset (0x14), 
                PA36,   32
            }

            Name (RSRC, ResourceTemplate ()
            {
                WordBusNumber (ResourceProducer, MinFixed, MaxFixed, PosDecode,
                    0x0000,             // Granularity
                    0x0000,             // Range Minimum
                    0x00FF,             // Range Maximum
                    0x0000,             // Translation Offset
                    0x0100,             // Length
                    0x00,, )
                IO (Decode16,
                    0x0CF8,             // Range Minimum
                    0x0CF8,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    )
                WordIO (ResourceProducer, MinFixed, MaxFixed, PosDecode, EntireRange,
                    0x0000,             // Granularity
                    0x0000,             // Range Minimum
                    0x0CF7,             // Range Maximum
                    0x0000,             // Translation Offset
                    0x0CF8,             // Length
                    0x00,, , TypeStatic, DenseTranslation)
                WordIO (ResourceProducer, MinFixed, MaxFixed, PosDecode, EntireRange,
                    0x0000,             // Granularity
                    0x0D00,             // Range Minimum
                    0xFFFF,             // Range Maximum
                    0x0000,             // Translation Offset
                    0xF300,             // Length
                    0x00,, , TypeStatic, DenseTranslation)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000A0000,         // Range Minimum
                    0x000BFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00020000,         // Length
                    0x00,, , AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000CC000,         // Range Minimum
                    0x000EFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00024000,         // Length
                    0x00,, _Y01, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x00000000,         // Range Minimum
                    0xFFF7FFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00000000,         // Length
                    0x00,, _Y00, AddressRangeMemory, TypeStatic)
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateDWordField (RSRC, \_SB.PCI0._Y00._MIN, BTMN)  // _MIN: Minimum Base Address
                CreateDWordField (RSRC, \_SB.PCI0._Y00._MAX, BTMX)  // _MAX: Maximum Base Address
                CreateDWordField (RSRC, \_SB.PCI0._Y00._LEN, BTLN)  // _LEN: Length
                BTMN = (TOMX << 0x10)
                BTMN += 0x00100000
                BTLN = ((BTMX - BTMN) + 0x01)
                CreateDWordField (RSRC, \_SB.PCI0._Y01._MIN, UMMN)  // _MIN: Minimum Base Address
                CreateDWordField (RSRC, \_SB.PCI0._Y01._MAX, UMMX)  // _MAX: Maximum Base Address
                CreateDWordField (RSRC, \_SB.PCI0._Y01._LEN, UMLN)  // _LEN: Length
                Local0 = 0x000C0000
                Local1 = PA14 /* \_SB_.PCI0.PA14 */
                While ((Local1 & 0x03))
                {
                    Local0 += 0x4000
                    Local1 >>= 0x04
                }

                UMMN = Local0
                Local0 = 0x000EFFFF
                Local1 = PA36 /* \_SB_.PCI0.PA36 */
                While ((Local1 & 0x30000000))
                {
                    Local0 -= 0x4000
                    Local1 <<= 0x04
                }

                UMMX = Local0
                UMLN = ((UMMX - UMMN) + 0x01)
                Return (RSRC) /* \_SB_.PCI0.RSRC */
            }

            OperationRegion (LRCR, PCI_Config, 0xA8, 0x04)
            Scope (\)
            {
                Field (\_SB.PCI0.LRCR, ByteAcc, NoLock, Preserve)
                {
                    LRON,   1, 
                    LRRV,   3, 
                    LREN,   1
                }
            }

            Device (PWR)
            {
                Name (_ADR, 0x00060000)  // _ADR: Address
                OperationRegion (CRSM, PCI_Config, 0x84, 0x08)
                OperationRegion (APMA, PCI_Config, 0x55, 0x01)
                OperationRegion (SME1, PCI_Config, 0x40, 0x02)
                OperationRegion (SMS1, PCI_Config, 0x42, 0x02)
                OperationRegion (CTHM, PCI_Config, 0x82, 0x01)
                Scope (\)
                {
                    Field (\_SB.PCI0.PWR.CRSM, ByteAcc, NoLock, Preserve)
                    {
                            ,   9, 
                        EFE2,   1, 
                        ERE2,   1, 
                            ,   2, 
                        EFE3,   1, 
                        ERE3,   1, 
                        Offset (0x04), 
                            ,   2, 
                        SRE2,   1
                    }

                    Field (\_SB.PCI0.PWR.SME1, ByteAcc, NoLock, Preserve)
                    {
                            ,   4, 
                        APAE,   1
                    }

                    Field (\_SB.PCI0.PWR.SMS1, ByteAcc, NoLock, WriteAsZeros)
                    {
                            ,   4, 
                        APAS,   1
                    }

                    Field (\_SB.PCI0.PWR.APMA, ByteAcc, NoLock, Preserve)
                    {
                        APAC,   8
                    }

                    Field (\_SB.PCI0.PWR.CTHM, ByteAcc, NoLock, Preserve)
                    {
                            ,   1, 
                        THLE,   1, 
                        THHE,   1, 
                        THEL,   1, 
                        THST,   1
                    }
                }
            }

            Device (EIO)
            {
                Name (_ADR, 0x00070000)  // _ADR: Address
                OperationRegion (PIRQ, PCI_Config, 0x48, 0x04)
                OperationRegion (PIR2, PCI_Config, 0x74, 0x01)
                OperationRegion (SIO, SystemIO, 0x03F0, 0x02)
                OperationRegion (FJIO, SystemIO, 0xFD60, 0x06)
                Scope (\)
                {
                    Field (\_SB.PCI0.EIO.FJIO, ByteAcc, NoLock, Preserve)
                    {
                        JIDC,   8, 
                        JDTC,   8, 
                        JIDB,   8, 
                        JDTB,   8, 
                        JIDA,   8, 
                        JDTA,   8
                    }

                    IndexField (JIDA, JDTA, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x09), 
                        RI0M,   1, 
                        RI1M,   1, 
                        RI2M,   1, 
                        RI3M,   1, 
                        RI0,    1, 
                        RI1,    1, 
                        RI2,    1, 
                        RI3,    1, 
                            ,   2, 
                        CVCL,   1, 
                            ,   3, 
                        BLCT,   2, 
                        Offset (0x20), 
                        G5P0,   8, 
                        G5C0,   8, 
                        G3P0,   8, 
                        G3C0,   8, 
                        Offset (0x40), 
                        SSF0,   8, 
                        SSF1,   8, 
                        SSM0,   8, 
                        SSM1,   8, 
                        SSI0,   8, 
                        SSTM,   8, 
                        SSF2,   8, 
                        SSM2,   8, 
                        SSI1,   8, 
                        Offset (0x52), 
                        G3P1,   8, 
                        G3C1,   8, 
                        G3P2,   8, 
                        G3C2,   8, 
                        QSWC,   8, 
                        Offset (0x60), 
                        SSS0,   8, 
                        SSS1,   8, 
                        Offset (0x71), 
                        RI4M,   1, 
                            ,   3, 
                        RI4,    1
                    }

                    IndexField (JIDB, JDTB, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x29), 
                        BRCL,   8, 
                        LCDB,   8, 
                        Offset (0x30), 
                        LCDC,   8, 
                        AMPV,   6
                    }

                    IndexField (JIDC, JDTC, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x02), 
                            ,   4, 
                        VSTB,   1, 
                        Offset (0x05), 
                            ,   6, 
                        ACPW,   1, 
                        Offset (0x0A), 
                        B1P,    1, 
                        B2P,    1, 
                        B1C,    1, 
                        B2C,    1, 
                        B1ER,   1, 
                        B2ER,   1, 
                        Offset (0x0B), 
                        B1CP,   8, 
                        B2CP,   8, 
                        Offset (0x0E), 
                        B1VH,   8, 
                        B1VL,   8, 
                        B2VH,   8, 
                        B2VL,   8, 
                        Offset (0x14), 
                        B1CH,   8, 
                        B1CL,   8, 
                        B2CH,   8, 
                        B2CL,   8, 
                        Offset (0x1A), 
                        B1LH,   8, 
                        B1LL,   8, 
                        B2LH,   8, 
                        B2LL,   8, 
                        B2ID,   4, 
                        B1ID,   4, 
                        Offset (0x20), 
                        BCTL,   8, 
                        Offset (0x28), 
                        CDLP,   8, 
                        HDLP,   8, 
                        FDLP,   8
                    }
                }

                Scope (\)
                {
                    IndexField (JIDA, JDTA, ByteAcc, NoLock, Preserve)
                    {
                        Offset (0x52), 
                        AMUT,   1
                    }
                }

                Device (MBIO)
                {
                    Name (_HID, EisaId ("PNP0C02") /* PNP Motherboard Resources */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0072,             // Range Minimum
                            0x0072,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x0080,             // Range Minimum
                            0x0080,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0092,             // Range Minimum
                            0x0092,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x00B0,             // Range Minimum
                            0x00B0,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            )
                        IO (Decode16,
                            0x00EA,             // Range Minimum
                            0x00EA,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x040B,             // Range Minimum
                            0x040B,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0480,             // Range Minimum
                            0x0480,             // Range Maximum
                            0x01,               // Alignment
                            0x10,               // Length
                            )
                        IO (Decode16,
                            0x04D0,             // Range Minimum
                            0x04D0,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x04D6,             // Range Minimum
                            0x04D6,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0xF800,             // Range Minimum
                            0xF800,             // Range Maximum
                            0x01,               // Alignment
                            0x80,               // Length
                            )
                        IO (Decode16,
                            0xF880,             // Range Minimum
                            0xF880,             // Range Maximum
                            0x01,               // Alignment
                            0x80,               // Length
                            )
                        IO (Decode16,
                            0xFD60,             // Range Minimum
                            0xFD60,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            )
                        IO (Decode16,
                            0xFE00,             // Range Minimum
                            0xFE00,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0xFF00,             // Range Minimum
                            0xFF00,             // Range Maximum
                            0x01,               // Alignment
                            0x40,               // Length
                            )
                        IO (Decode16,
                            0xFF80,             // Range Minimum
                            0xFF80,             // Range Maximum
                            0x01,               // Alignment
                            0x20,               // Length
                            )
                    })
                }

                Device (DMAC)
                {
                    Name (_HID, EisaId ("PNP0200") /* PC-class DMA Controller */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0000,             // Range Minimum
                            0x0000,             // Range Maximum
                            0x01,               // Alignment
                            0x10,               // Length
                            )
                        IO (Decode16,
                            0x0081,             // Range Minimum
                            0x0081,             // Range Maximum
                            0x01,               // Alignment
                            0x0F,               // Length
                            )
                        IO (Decode16,
                            0x00C0,             // Range Minimum
                            0x00C0,             // Range Maximum
                            0x01,               // Alignment
                            0x20,               // Length
                            )
                        DMA (Compatibility, NotBusMaster, Transfer16, )
                            {4}
                    })
                }

                Device (PIC)
                {
                    Name (_HID, EisaId ("PNP0000") /* 8259-compatible Programmable Interrupt Controller */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0020,             // Range Minimum
                            0x0020,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IO (Decode16,
                            0x00A0,             // Range Minimum
                            0x00A0,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IRQNoFlags ()
                            {2}
                    })
                }

                Device (MATH)
                {
                    Name (_HID, EisaId ("PNP0C04") /* x87-compatible Floating Point Processing Unit */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x00F0,             // Range Minimum
                            0x00F0,             // Range Maximum
                            0x01,               // Alignment
                            0x0F,               // Length
                            )
                        IRQNoFlags ()
                            {13}
                    })
                }

                Device (TIME)
                {
                    Name (_HID, EisaId ("PNP0100") /* PC-class System Timer */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0040,             // Range Minimum
                            0x0040,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            )
                        IRQNoFlags ()
                            {0}
                    })
                }

                Device (RTC)
                {
                    Name (_HID, EisaId ("PNP0B00") /* AT Real-Time Clock */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0070,             // Range Minimum
                            0x0070,             // Range Maximum
                            0x01,               // Alignment
                            0x02,               // Length
                            )
                        IRQNoFlags ()
                            {8}
                    })
                }

                Device (SPKR)
                {
                    Name (_HID, EisaId ("PNP0800") /* Microsoft Sound System Compatible Device */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0061,             // Range Minimum
                            0x0061,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                    })
                }

                Device (PS2M)
                {
                    Name (_HID, EisaId ("PNP0F13") /* PS/2 Mouse */)  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IRQNoFlags ()
                            {12}
                    })
                }

                Device (KBC)
                {
                    Name (R101, 0x0303D041)
                    Name (R106, 0x2003D041)
                    Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
                    {
                        If (SIDF)
                        {
                            Return (R101) /* \_SB_.PCI0.EIO_.KBC_.R101 */
                        }
                        Else
                        {
                            Return (R106) /* \_SB_.PCI0.EIO_.KBC_.R106 */
                        }
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0060,             // Range Minimum
                            0x0060,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0064,             // Range Minimum
                            0x0064,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IRQNoFlags ()
                            {1}
                    })
                }

                Device (EC)
                {
                    Name (_HID, EisaId ("PNP0C09") /* Embedded Controller Device */)  // _HID: Hardware ID
                    Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
                    {
                        IO (Decode16,
                            0x0062,             // Range Minimum
                            0x0062,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IO (Decode16,
                            0x0066,             // Range Minimum
                            0x0066,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                    })
                    Name (_GPE, 0x00)  // _GPE: General Purpose Events
                    Scope (\)
                    {
                        Name (ECOK, Zero)
                    }

                    Method (_REG, 2, NotSerialized)  // _REG: Region Availability
                    {
                        If ((Arg0 == 0x03))
                        {
                            ECOK = Arg1
                        }
                    }

                    Mutex (SBX0, 0x00)
                    OperationRegion (SMB, EmbeddedControl, 0x00, 0x40)
                    Field (SMB, ByteAcc, Lock, Preserve)
                    {
                        Offset (0x18), 
                        PRTC,   8, 
                        STS,    8, 
                        ADDR,   8, 
                        CMD,    8, 
                        DATA,   256, 
                        BCNT,   8, 
                        AADR,   8, 
                        ADB0,   8, 
                        ADB1,   8
                    }

                    Field (SMB, ByteAcc, Lock, Preserve)
                    {
                        Offset (0x1C), 
                        DAT0,   8, 
                        DAT1,   8
                    }

                    Scope (\)
                    {
                        Field (\_SB.PCI0.EIO.EC.SMB, ByteAcc, Lock, Preserve)
                        {
                            Offset (0x04), 
                            ECCM,   8, 
                            ECD1,   8, 
                            ECD2,   8, 
                            ECD3,   8
                        }
                    }

                    Method (SWTC, 1, NotSerialized)
                    {
                        Local0 = Arg0
                        Local2 = 0x07
                        Local1 = 0x01
                        While ((Local1 == 0x01))
                        {
                            If ((STS & 0x80))
                            {
                                Local2 = (STS & 0x1F)
                                Local1 = 0x00
                            }
                            ElseIf ((Local0 < 0x0A))
                            {
                                Local2 = 0x18
                                Local1 = 0x00
                            }
                            Else
                            {
                                Sleep (0x0A)
                                Local0 -= 0x0A
                            }
                        }

                        Return (Local2)
                    }

                    Method (SBR, 3, NotSerialized)
                    {
                        Local0 = Package (0x04)
                            {
                                0x07, 
                                0x00, 
                                0x00, 
                                0x00
                            }
                        If (!ECOK)
                        {
                            Return (Local0)
                        }

                        If ((Arg0 != 0x03))
                        {
                            If ((Arg0 != 0x05))
                            {
                                If ((Arg0 != 0x07))
                                {
                                    If ((Arg0 != 0x09))
                                    {
                                        If ((Arg0 != 0x0B))
                                        {
                                            Local0 [0x00] = 0x19
                                            Return (Local0)
                                        }
                                    }
                                }
                            }
                        }

                        If ((Acquire (SBX0, 0xFFFF) == 0x00))
                        {
                            If ((PRTC != 0x00))
                            {
                                Local0 [0x00] = 0x1A
                            }
                            Else
                            {
                                ADDR = ((Arg1 << One) | One)
                                CMD = Arg2
                                PRTC = Arg0
                                Local0 [0x00] = SWTC (0x03E8)
                                If ((Arg0 == 0x05))
                                {
                                    Local0 [0x01] = 0x01
                                    Local0 [0x02] = DAT0 /* \_SB_.PCI0.EIO_.EC__.DAT0 */
                                }

                                If ((Arg0 == 0x07))
                                {
                                    Local0 [0x01] = 0x01
                                    Local0 [0x02] = DAT0 /* \_SB_.PCI0.EIO_.EC__.DAT0 */
                                }

                                If ((Arg0 == 0x09))
                                {
                                    Local0 [0x01] = 0x02
                                    Local1 = DAT1 /* \_SB_.PCI0.EIO_.EC__.DAT1 */
                                    Local1 <<= 0x08
                                    Local1 += DAT0 /* \_SB_.PCI0.EIO_.EC__.DAT0 */
                                    Local0 [0x02] = Local1
                                }

                                If ((Arg0 == 0x0B))
                                {
                                    Local0 [0x01] = BCNT /* \_SB_.PCI0.EIO_.EC__.BCNT */
                                    Local0 [0x02] = DATA /* \_SB_.PCI0.EIO_.EC__.DATA */
                                }
                            }

                            Release (SBX0)
                        }

                        Return (Local0)
                    }

                    Method (SBW, 6, NotSerialized)
                    {
                        Local0 = Package (0x04)
                            {
                                0x07, 
                                0x00, 
                                0x00, 
                                0x00
                            }
                        If (!ECOK)
                        {
                            Return (Local0)
                        }

                        If ((Arg0 != 0x02))
                        {
                            If ((Arg0 != 0x04))
                            {
                                If ((Arg0 != 0x06))
                                {
                                    If ((Arg0 != 0x08))
                                    {
                                        If ((Arg0 != 0x0A))
                                        {
                                            Local0 [0x00] = 0x19
                                            Return (Local0)
                                        }
                                    }
                                }
                            }
                        }

                        If ((Acquire (SBX0, 0xFFFF) == 0x00))
                        {
                            If ((PRTC != 0x00))
                            {
                                Local0 [0x00] = 0x1A
                            }
                            Else
                            {
                                ADDR = (Arg1 << 0x01)
                                CMD = Arg2
                                BCNT = Arg3
                                If ((Arg0 == 0x06))
                                {
                                    DAT0 = Arg4
                                }

                                If ((Arg0 == 0x08))
                                {
                                    DAT0 = (Arg4 & 0xFF)
                                    DAT1 = (Arg4 >> 0x08)
                                }

                                If ((Arg0 == 0x0A))
                                {
                                    DATA = Arg4
                                }

                                PRTC = Arg0
                                Local0 [0x00] = SWTC (0x03E8)
                            }

                            Release (SBX0)
                        }

                        Return (Local0)
                    }

                    Method (SBA, 0, NotSerialized)
                    {
                        Local0 = Package (0x04)
                            {
                                0x07, 
                                0x00, 
                                0x00, 
                                0x00
                            }
                        If (!ECOK)
                        {
                            Return (Local0)
                        }

                        If ((Acquire (SBX0, 0xFFFF) == 0x00))
                        {
                            If ((STS & 0x40))
                            {
                                Local0 [0x00] = 0x00
                                Local0 [0x01] = AADR /* \_SB_.PCI0.EIO_.EC__.AADR */
                                Local0 [0x02] = 0x02
                                Local1 = (ADB1 << 0x08)
                                Local1 += ADB0 /* \_SB_.PCI0.EIO_.EC__.ADB0 */
                                Local0 [0x03] = Local1
                                STS = 0x00
                            }
                            Else
                            {
                                Local0 [0x00] = 0x01
                            }

                            Release (SBX0)
                        }

                        Return (Local0)
                    }
                }

                Scope (\_SB.PCI0.EIO.EC)
                {
                    Method (_Q2F, 0, NotSerialized)  // _Qxx: EC Query, xx=0x00-0xFF
                    {
                    }
                }

                Name (UA1W, Package (0x02)
                {
                    0x0A, 
                    0x03
                })
                Field (SIO, ByteAcc, NoLock, Preserve)
                {
                    SIID,   8, 
                    SIDT,   8
                }

                IndexField (SIID, SIDT, ByteAcc, NoLock, Preserve)
                {
                    Offset (0x07), 
                    LDN,    8, 
                    Offset (0x30), 
                    ACT,    1, 
                        ,   6, 
                    FACT,   1, 
                    Offset (0x60), 
                    IOHI,   8, 
                    IOLO,   8, 
                    Offset (0x70), 
                    INTS,   8, 
                    Offset (0x74), 
                    DMAS,   8, 
                    Offset (0xF0), 
                    PPM,    8, 
                    LDC1,   8, 
                    LDC2,   8, 
                    LDC3,   8, 
                    LDC4,   8, 
                    LDC5,   8
                }

                Alias (PPM, LDC0)
                Mutex (MTXS, 0x00)
                Method (ENTR, 1, NotSerialized)
                {
                    Acquire (MTXS, 0xFFFF)
                    SIID = 0x20
                    While ((SIDT == 0xFF))
                    {
                        SIID = 0x51
                        SIID = 0x23
                        SIID = 0x20
                    }

                    If ((Arg0 == 0x07))
                    {
                        LDN = Zero
                    }
                    ElseIf ((Arg0 == 0x00))
                    {
                        LDN = 0x04
                    }
                    ElseIf (((Arg0 == 0x02) || (Arg0 == 0x03)))
                    {
                        LDN = 0x05
                    }
                    Else
                    {
                        LDN = 0x03
                    }
                }

                Method (EXIT, 0, NotSerialized)
                {
                    SIID = 0xBB
                    Release (MTXS)
                }

                Method (SETR, 5, NotSerialized)
                {
                    ENTR (Arg0)
                    IOLO = (Arg1 & 0xFF)
                    IOHI = (Arg1 >> 0x08)
                    INTS = (FindSetRightBit (Arg3) - One)
                    If ((((Arg0 == 0x07) || (Arg0 == 0x05)) || (Arg0 == 0x03)))
                    {
                        DMAS = (FindSetRightBit (Arg4) - One)
                    }

                    If (Arg1)
                    {
                        ACT = One
                        If (((Arg0 == 0x02) || (Arg0 == 0x03)))
                        {
                            FACT = One
                        }
                    }
                    Else
                    {
                        ACT = Zero
                        If (((Arg0 == 0x02) || (Arg0 == 0x03)))
                        {
                            FACT = Zero
                        }
                    }

                    EXIT ()
                }

                Method (GETR, 5, NotSerialized)
                {
                    Arg1 = Zero
                    Arg3 = Zero
                    Arg4 = Zero
                    ENTR (Arg0)
                    If (ACT)
                    {
                        Arg1 = ((IOHI << 0x08) + IOLO) /* \_SB_.PCI0.EIO_.IOLO */
                        Arg3 = (One << INTS) /* \_SB_.PCI0.EIO_.INTS */
                        If ((((Arg0 == 0x07) || (Arg0 == 0x05)) || (Arg0 == 0x03)))
                        {
                            Arg4 = (One << DMAS) /* \_SB_.PCI0.EIO_.DMAS */
                        }
                    }

                    EXIT ()
                }

                Method (SETM, 1, NotSerialized)
                {
                    ENTR (Arg0)
                    If ((Arg0 == 0x02))
                    {
                        DMAS = 0x04
                        LDC0 = 0x20
                        LDC1 = 0x0D
                        LDC2 = 0x0C
                    }
                    ElseIf ((Arg0 == 0x03))
                    {
                        LDC0 = 0x20
                        LDC1 = 0x0D
                        LDC2 = 0x0C
                    }
                    ElseIf ((Arg0 == 0x04))
                    {
                        If ((PPF == One))
                        {
                            PPM = 0x88
                        }
                        Else
                        {
                            PPM = 0x8C
                        }
                    }
                    ElseIf ((Arg0 == 0x05))
                    {
                        PPM = 0x8A
                    }
                    ElseIf ((Arg0 == 0x06))
                    {
                        PPM = 0x89
                    }

                    EXIT ()
                }

                Method (CHKM, 1, NotSerialized)
                {
                    If ((Arg0 == 0x00))
                    {
                        If (SPAF)
                        {
                            Return (One)
                        }
                    }
                    ElseIf ((Arg0 == 0x02))
                    {
                        If ((SPBF == One))
                        {
                            Return (One)
                        }
                    }
                    ElseIf ((Arg0 == 0x03))
                    {
                        If ((SPBF == 0x02))
                        {
                            Return (One)
                        }
                    }
                    ElseIf ((Arg0 == 0x04))
                    {
                        If (((PPF == One) || (PPF == 0x02)))
                        {
                            Return (One)
                        }
                    }
                    ElseIf ((Arg0 == 0x05))
                    {
                        If ((PPF == 0x03))
                        {
                            Return (One)
                        }
                    }
                    ElseIf ((Arg0 == 0x06))
                    {
                        If ((PPF == 0x04))
                        {
                            Return (One)
                        }
                    }
                    ElseIf ((Arg0 == 0x07))
                    {
                        If (FDCF)
                        {
                            Return (One)
                        }
                    }

                    Return (Zero)
                }

                Device (UAR1)
                {
                    Name (_HID, EisaId ("PNP0501") /* 16550A-compatible COM Serial Port */)  // _HID: Hardware ID
                    Name (_UID, 0x01)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x03F8,             // Range Minimum
                            0x03F8,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            _Y02)
                        IRQNoFlags (_Y03)
                            {4}
                    })
                    Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
                    {
                        Return (UA1W) /* \_SB_.PCI0.EIO_.UA1W */
                    }

                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x03F8,             // Range Minimum
                                0x03F8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x02F8,             // Range Minimum
                                0x02F8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03E8,             // Range Minimum
                                0x03E8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x02E8,             // Range Minimum
                                0x02E8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        EndDependentFn ()
                        IRQNoFlags ()
                            {3,4,10,11}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (CHKM (0x00))
                        {
                            GETR (0x00, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                            If (Local0)
                            {
                                Return (0x0F)
                            }
                            Else
                            {
                                Return (0x0D)
                            }
                        }
                        Else
                        {
                            Return (0x00)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.UAR1._Y02._MIN, IO11)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.UAR1._Y02._MAX, IO12)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.UAR1._Y03._INT, IRQ1)  // _INT: Interrupts
                        GETR (0x00, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                        IO11 = Local0
                        IO12 = Local0
                        IRQ1 = Local2
                        Return (RSRC) /* \_SB_.PCI0.EIO_.UAR1.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x04, IO11)
                        CreateWordField (Arg0, 0x09, IRQ1)
                        SETR (0x00, IO11, Zero, IRQ1, Zero)
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        SETR (0x00, Zero, Zero, Zero, Zero)
                    }

                    Method (_INI, 0, NotSerialized)  // _INI: Initialize
                    {
                        If (CHKM (0x00))
                        {
                            SETM (0x00)
                        }
                    }
                }

                Device (IRDA)
                {
                    Name (_HID, EisaId ("PNP0510") /* Generic IRDA-compatible Device */)  // _HID: Hardware ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x02F8,             // Range Minimum
                            0x02F8,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            _Y04)
                        IRQNoFlags (_Y05)
                            {3}
                    })
                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03F8,             // Range Minimum
                                0x03F8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x02F8,             // Range Minimum
                                0x02F8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03E8,             // Range Minimum
                                0x03E8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x02E8,             // Range Minimum
                                0x02E8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        EndDependentFn ()
                        IRQNoFlags ()
                            {3,4,10,11}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (CHKM (0x02))
                        {
                            GETR (0x02, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                            If (Local0)
                            {
                                Return (0x0F)
                            }
                            Else
                            {
                                Return (0x0D)
                            }
                        }
                        Else
                        {
                            Return (0x00)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.IRDA._Y04._MIN, IO11)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.IRDA._Y04._MAX, IO12)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.IRDA._Y05._INT, IRQ1)  // _INT: Interrupts
                        GETR (0x02, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                        IO11 = Local0
                        IO12 = Local0
                        IRQ1 = Local2
                        Return (RSRC) /* \_SB_.PCI0.EIO_.IRDA.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x04, IO11)
                        CreateWordField (Arg0, 0x09, IRQ1)
                        SETR (0x02, IO11, Zero, IRQ1, Zero)
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        SETR (0x02, Zero, Zero, Zero, Zero)
                    }

                    Method (_INI, 0, NotSerialized)  // _INI: Initialize
                    {
                        If (CHKM (0x02))
                        {
                            SETM (0x02)
                        }
                    }
                }

                Device (FIR)
                {
                    Name (_HID, EisaId ("ALI5123"))  // _HID: Hardware ID
                    Name (_CID, EisaId ("PNP0510") /* Generic IRDA-compatible Device */)  // _CID: Compatible ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x02E8,             // Range Minimum
                            0x02E8,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            _Y06)
                        IRQNoFlags (_Y07)
                            {3}
                        DMA (Compatibility, NotBusMaster, Transfer8, _Y08)
                            {}
                    })
                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03F8,             // Range Minimum
                                0x03F8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x02F8,             // Range Minimum
                                0x02F8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03E8,             // Range Minimum
                                0x03E8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x02E8,             // Range Minimum
                                0x02E8,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                        }
                        EndDependentFn ()
                        IRQNoFlags ()
                            {3,4,10,11}
                        DMA (Compatibility, NotBusMaster, Transfer8, )
                            {0,1,3}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (CHKM (0x03))
                        {
                            GETR (0x03, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                            If (Local0)
                            {
                                Return (0x0F)
                            }
                            Else
                            {
                                Return (0x0D)
                            }
                        }
                        Else
                        {
                            Return (0x00)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FIR._Y06._MIN, IO11)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FIR._Y06._MAX, IO12)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FIR._Y07._INT, IRQ1)  // _INT: Interrupts
                        CreateByteField (RSRC, \_SB.PCI0.EIO.FIR._Y08._DMA, DMA1)  // _DMA: Direct Memory Access
                        GETR (0x03, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                        IO11 = Local0
                        IO12 = Local0
                        IRQ1 = Local2
                        DMA1 = Local3
                        Return (RSRC) /* \_SB_.PCI0.EIO_.FIR_.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x04, IO11)
                        CreateWordField (Arg0, 0x09, IRQ1)
                        CreateByteField (Arg0, 0x0C, DMA1)
                        SETR (0x03, IO11, Zero, IRQ1, DMA1)
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        SETR (0x03, Zero, Zero, Zero, Zero)
                    }

                    Method (_INI, 0, NotSerialized)  // _INI: Initialize
                    {
                        If (CHKM (0x03))
                        {
                            SETM (0x03)
                        }
                    }
                }

                Device (LPT)
                {
                    Name (_HID, EisaId ("PNP0400") /* Standard LPT Parallel Port */)  // _HID: Hardware ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x0378,             // Range Minimum
                            0x0378,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            _Y09)
                        IO (Decode16,
                            0x0778,             // Range Minimum
                            0x0778,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            _Y0A)
                        IRQNoFlags (_Y0B)
                            {7}
                    })
                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x0378,             // Range Minimum
                                0x0378,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0778,             // Range Minimum
                                0x0778,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {7}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x0278,             // Range Minimum
                                0x0278,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0678,             // Range Minimum
                                0x0678,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {7}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03BC,             // Range Minimum
                                0x03BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IO (Decode16,
                                0x07BC,             // Range Minimum
                                0x07BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {7}
                        }
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x0378,             // Range Minimum
                                0x0378,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0778,             // Range Minimum
                                0x0778,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {5}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x0278,             // Range Minimum
                                0x0278,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0678,             // Range Minimum
                                0x0678,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {5}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03BC,             // Range Minimum
                                0x03BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IO (Decode16,
                                0x07BC,             // Range Minimum
                                0x07BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {5}
                        }
                        EndDependentFn ()
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (CHKM (0x04))
                        {
                            GETR (0x04, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                            If (Local0)
                            {
                                Return (0x0F)
                            }
                            Else
                            {
                                Return (0x0D)
                            }
                        }
                        Else
                        {
                            Return (0x00)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LPT._Y09._MIN, IO11)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LPT._Y09._MAX, IO12)  // _MAX: Maximum Base Address
                        CreateByteField (RSRC, \_SB.PCI0.EIO.LPT._Y09._LEN, IO1L)  // _LEN: Length
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LPT._Y0A._MIN, IO21)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LPT._Y0A._MAX, IO22)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LPT._Y0B._INT, IRQ1)  // _INT: Interrupts
                        GETR (0x04, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                        IO11 = Local0
                        IO12 = Local0
                        If ((Local0 == 0x03BC))
                        {
                            IO1L = 0x04
                        }
                        Else
                        {
                            IO1L = 0x08
                        }

                        IO21 = (Local0 + 0x0400)
                        IO22 = IO21 /* \_SB_.PCI0.EIO_.LPT_._CRS.IO21 */
                        IRQ1 = Local2
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LPT_.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x04, IO11)
                        CreateWordField (Arg0, 0x11, IRQ1)
                        SETR (0x04, IO11, Zero, IRQ1, Zero)
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        SETR (0x04, Zero, Zero, Zero, Zero)
                    }

                    Method (_INI, 0, NotSerialized)  // _INI: Initialize
                    {
                        If (CHKM (0x04))
                        {
                            SETM (0x04)
                        }
                    }
                }

                Device (ECP)
                {
                    Name (_HID, EisaId ("PNP0401") /* ECP Parallel Port */)  // _HID: Hardware ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x0378,             // Range Minimum
                            0x0378,             // Range Maximum
                            0x01,               // Alignment
                            0x08,               // Length
                            _Y0C)
                        IO (Decode16,
                            0x0778,             // Range Minimum
                            0x0778,             // Range Maximum
                            0x01,               // Alignment
                            0x04,               // Length
                            _Y0D)
                        IRQNoFlags (_Y0E)
                            {7}
                        DMA (Compatibility, NotBusMaster, Transfer8, _Y0F)
                            {}
                    })
                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x0378,             // Range Minimum
                                0x0378,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0778,             // Range Minimum
                                0x0778,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {7}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x0278,             // Range Minimum
                                0x0278,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0678,             // Range Minimum
                                0x0678,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {7}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03BC,             // Range Minimum
                                0x03BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IO (Decode16,
                                0x07BC,             // Range Minimum
                                0x07BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {7}
                        }
                        StartDependentFn (0x00, 0x01)
                        {
                            IO (Decode16,
                                0x0378,             // Range Minimum
                                0x0378,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0778,             // Range Minimum
                                0x0778,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {5}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x0278,             // Range Minimum
                                0x0278,             // Range Maximum
                                0x01,               // Alignment
                                0x08,               // Length
                                )
                            IO (Decode16,
                                0x0678,             // Range Minimum
                                0x0678,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {5}
                        }
                        StartDependentFnNoPri ()
                        {
                            IO (Decode16,
                                0x03BC,             // Range Minimum
                                0x03BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IO (Decode16,
                                0x07BC,             // Range Minimum
                                0x07BC,             // Range Maximum
                                0x01,               // Alignment
                                0x04,               // Length
                                )
                            IRQNoFlags ()
                                {5}
                        }
                        EndDependentFn ()
                        DMA (Compatibility, NotBusMaster, Transfer8, )
                            {1,3}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (CHKM (0x05))
                        {
                            GETR (0x05, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                            If (Local0)
                            {
                                Return (0x0F)
                            }
                            Else
                            {
                                Return (0x0D)
                            }
                        }
                        Else
                        {
                            Return (0x00)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.ECP._Y0C._MIN, IO11)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.ECP._Y0C._MAX, IO12)  // _MAX: Maximum Base Address
                        CreateByteField (RSRC, \_SB.PCI0.EIO.ECP._Y0C._LEN, IO1L)  // _LEN: Length
                        CreateWordField (RSRC, \_SB.PCI0.EIO.ECP._Y0D._MIN, IO21)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.ECP._Y0D._MAX, IO22)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.ECP._Y0E._INT, IRQ1)  // _INT: Interrupts
                        CreateByteField (RSRC, \_SB.PCI0.EIO.ECP._Y0F._DMA, DMA1)  // _DMA: Direct Memory Access
                        GETR (0x05, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                        IO11 = Local0
                        IO12 = Local0
                        If ((Local0 == 0x03BC))
                        {
                            IO1L = 0x04
                        }
                        Else
                        {
                            IO1L = 0x08
                        }

                        IO21 = (Local0 + 0x0400)
                        IO22 = IO21 /* \_SB_.PCI0.EIO_.ECP_._CRS.IO21 */
                        IRQ1 = Local2
                        DMA1 = Local3
                        Return (RSRC) /* \_SB_.PCI0.EIO_.ECP_.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x04, IO11)
                        CreateWordField (Arg0, 0x11, IRQ1)
                        CreateByteField (Arg0, 0x14, DMA1)
                        SETR (0x05, IO11, Zero, IRQ1, DMA1)
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        SETR (0x05, Zero, Zero, Zero, Zero)
                    }

                    Method (_INI, 0, NotSerialized)  // _INI: Initialize
                    {
                        If (CHKM (0x05))
                        {
                            SETM (0x05)
                        }
                    }
                }

                Device (FDC)
                {
                    Name (_HID, EisaId ("PNP0700"))  // _HID: Hardware ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IO (Decode16,
                            0x03F0,             // Range Minimum
                            0x03F0,             // Range Maximum
                            0x01,               // Alignment
                            0x06,               // Length
                            _Y10)
                        IO (Decode16,
                            0x03F7,             // Range Minimum
                            0x03F7,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            _Y11)
                        IRQNoFlags (_Y12)
                            {6}
                        DMA (Compatibility, NotBusMaster, Transfer8, _Y13)
                            {2}
                    })
                    Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
                    {
                        IO (Decode16,
                            0x03F0,             // Range Minimum
                            0x03F0,             // Range Maximum
                            0x01,               // Alignment
                            0x06,               // Length
                            )
                        IO (Decode16,
                            0x03F7,             // Range Minimum
                            0x03F7,             // Range Maximum
                            0x01,               // Alignment
                            0x01,               // Length
                            )
                        IRQNoFlags ()
                            {6}
                        DMA (Compatibility, NotBusMaster, Transfer8, )
                            {2}
                    })
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (CHKM (0x07))
                        {
                            GETR (0x07, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                            If (Local0)
                            {
                                Return (0x0F)
                            }
                            Else
                            {
                                Return (0x0D)
                            }
                        }
                        Else
                        {
                            Return (0x00)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FDC._Y10._MIN, IO11)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FDC._Y10._MAX, IO12)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FDC._Y11._MIN, IO21)  // _MIN: Minimum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FDC._Y11._MAX, IO22)  // _MAX: Maximum Base Address
                        CreateWordField (RSRC, \_SB.PCI0.EIO.FDC._Y12._INT, IRQ1)  // _INT: Interrupts
                        CreateByteField (RSRC, \_SB.PCI0.EIO.FDC._Y13._DMA, DMA1)  // _DMA: Direct Memory Access
                        GETR (0x07, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                        IO11 = Local0
                        IO12 = Local0
                        IO21 = (Local0 + 0x07)
                        IO22 = IO21 /* \_SB_.PCI0.EIO_.FDC_._CRS.IO21 */
                        IRQ1 = Local2
                        DMA1 = Local3
                        Return (RSRC) /* \_SB_.PCI0.EIO_.FDC_.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x04, IO11)
                        CreateWordField (Arg0, 0x11, IRQ1)
                        CreateByteField (Arg0, 0x14, DMA1)
                        SETR (0x07, IO11, Zero, IRQ1, DMA1)
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        SETR (0x07, Zero, Zero, Zero, Zero)
                    }
                }

                Device (FJEX)
                {
                    Name (_HID, "FUJ02B1")  // _HID: Hardware ID
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (0x0F)
                    }

                    Method (RBLL, 0, NotSerialized)
                    {
                        Return (BLLM) /* \BLLM */
                    }

                    Scope (\)
                    {
                        Name (LBLL, 0x00)
                        Name (LLCD, Ones)
                    }

                    Method (GBLL, 0, NotSerialized)
                    {
                        Local2 = LBLL /* \LBLL */
                        Local1 = LCDB /* \LCDB */
                        If ((LLCD != Local1))
                        {
                            LLCD = Local1
                            Name (BBCT, Buffer (BLLM){})
                            BBCT = BLLT /* \BLLT */
                            Local0 = BLLM /* \BLLM */
                            While (Local0)
                            {
                                Local0--
                                If ((GBUF (BBCT, Local0) == Local1))
                                {
                                    Local2 = Local0
                                    LBLL = Local0
                                    Local0 = Zero
                                }
                            }
                        }

                        If (BHKF)
                        {
                            BHKF = Zero
                            Local2 |= 0x80000000
                        }

                        Return (Local2)
                    }

                    Method (SBLL, 1, NotSerialized)
                    {
                        If ((Arg0 < BLLM))
                        {
                            Name (BBCT, Buffer (BLLM){})
                            BBCT = BLLT /* \BLLT */
                            CreateByteField (BBCT, Arg0, BLL0)
                            LCDB = BLL0 /* \_SB_.PCI0.EIO_.FJEX.SBLL.BLL0 */
                            DVID = Arg0
                            CMD = 0x82
                            SSMI = Zero
                        }
                    }

                    Method (GBUF, 2, NotSerialized)
                    {
                        CreateByteField (Arg0, Arg1, BLL0)
                        Return (BLL0) /* \_SB_.PCI0.EIO_.FJEX.GBUF.BLL0 */
                    }

                    Method (RVOL, 0, NotSerialized)
                    {
                        Return (VOLM) /* \VOLM */
                    }

                    Scope (\)
                    {
                        Name (VOLL, 0x00)
                        Name (LVOL, Ones)
                    }

                    Method (GVOL, 0, NotSerialized)
                    {
                        Local2 = VOLL /* \VOLL */
                        Local1 = AMPV /* \AMPV */
                        If ((LVOL != Local1))
                        {
                            LVOL = Local1
                            Name (VLCT, Buffer (VOLM){})
                            VLCT = VOLT /* \VOLT */
                            Local0 = VOLM /* \VOLM */
                            While (Local0)
                            {
                                Local0--
                                If ((GBUF (VLCT, Local0) == Local1))
                                {
                                    Local2 = Local0
                                    VOLL = Local0
                                    Local0 = Zero
                                }
                            }
                        }

                        If ((AMUT == 0x01))
                        {
                            Local2 |= 0x40000000
                        }

                        If (VHKF)
                        {
                            VHKF = Zero
                            Local2 |= 0x80000000
                        }

                        Return (Local2)
                    }

                    Method (SVOL, 1, NotSerialized)
                    {
                        If ((Arg0 & 0x40000000))
                        {
                            AMUT = 0x01
                        }
                        Else
                        {
                            AMUT = 0x00
                        }

                        Local0 = (Arg0 & 0x3FFFFFFF)
                        If ((Local0 < VOLM))
                        {
                            Name (VLCT, Buffer (VOLM){})
                            VLCT = VOLT /* \VOLT */
                            CreateByteField (VLCT, Local0, VOL0)
                            AMPV = VOL0 /* \_SB_.PCI0.EIO_.FJEX.SVOL.VOL0 */
                            DVID = Local0
                            CMD = 0x90
                            SSMI = Zero
                        }
                    }

                    Method (GMOU, 0, NotSerialized)
                    {
                        DVID = 0x02
                        CMD = 0x91
                        SSMI = Zero
                        Local0 = DVID /* \DVID */
                        If (MHKF)
                        {
                            MHKF = Zero
                            Local0 |= 0x80000000
                        }

                        Return (Local0)
                    }

                    Method (SMOU, 1, NotSerialized)
                    {
                        If ((Arg0 <= One))
                        {
                            DVID = Arg0
                            CMD = 0x91
                            SSMI = Zero
                        }
                    }

                    Method (GHKS, 0, NotSerialized)
                    {
                        Return (AHKF) /* \AHKF */
                    }

                    Method (GSIF, 0, NotSerialized)
                    {
                        If (IMTF)
                        {
                            RGSI |= 0x08
                        }
                        Else
                        {
                            RGSI &= 0xFFFFFFF7
                        }

                        Return (RGSI) /* \RGSI */
                    }
                }

                Field (PIRQ, ByteAcc, NoLock, Preserve)
                {
                    PIRA,   4, 
                    PIRB,   4, 
                    PIRC,   4, 
                    PIRD,   4, 
                    PIRE,   4, 
                    PIRF,   4, 
                    PIRG,   4, 
                    PIRH,   4
                }

                Field (PIR2, ByteAcc, NoLock, Preserve)
                {
                    PIRU,   4
                }

                Name (CVPI, Buffer (0x10)
                {
                    /* 0000 */  0x00, 0x09, 0x03, 0x0A, 0x04, 0x05, 0x07, 0x06,  // ........
                    /* 0008 */  0x01, 0x0B, 0x00, 0x0C, 0x00, 0x0E, 0x00, 0x0F   // ........
                })
                Name (CVIP, Buffer (0x10)
                {
                    /* 0000 */  0x00, 0x08, 0x00, 0x02, 0x04, 0x05, 0x07, 0x06,  // ........
                    /* 0008 */  0x00, 0x01, 0x03, 0x09, 0x0B, 0x00, 0x0D, 0x0F   // ........
                })
                Device (LNKA)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x01)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y14)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKA._Y14._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKA.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRA)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKA._Y14._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRA, IRQA)
                        If (IRQA)
                        {
                            IRQ0 = (One << IRQA) /* \_SB_.PCI0.EIO_.LNKA._CRS.IRQA */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKA.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQA)
                            PIRA = IRQA /* \_SB_.PCI0.EIO_.LNKA._SRS.IRQA */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRA = Zero
                    }
                }

                Device (LNKB)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x02)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y15)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKB._Y15._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKB.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRB)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKB._Y15._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRB, IRQB)
                        If (IRQB)
                        {
                            IRQ0 = (One << IRQB) /* \_SB_.PCI0.EIO_.LNKB._CRS.IRQB */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKB.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQB)
                            PIRB = IRQB /* \_SB_.PCI0.EIO_.LNKB._SRS.IRQB */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRB = Zero
                    }
                }

                Device (LNKC)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x03)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y16)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKC._Y16._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKC.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRC)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKC._Y16._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRC, IRQC)
                        If (IRQC)
                        {
                            IRQ0 = (One << IRQC) /* \_SB_.PCI0.EIO_.LNKC._CRS.IRQC */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKC.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQC)
                            PIRC = IRQC /* \_SB_.PCI0.EIO_.LNKC._SRS.IRQC */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRC = Zero
                    }
                }

                Device (LNKD)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x04)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y17)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKD._Y17._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKD.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRD)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKD._Y17._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRD, IRQD)
                        If (IRQD)
                        {
                            IRQ0 = (One << IRQD) /* \_SB_.PCI0.EIO_.LNKD._CRS.IRQD */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKD.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQD)
                            PIRD = IRQD /* \_SB_.PCI0.EIO_.LNKD._SRS.IRQD */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRD = Zero
                    }
                }

                Device (LNKE)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x05)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y18)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKE._Y18._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKE.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRE)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKE._Y18._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRE, IRQE)
                        If (IRQE)
                        {
                            IRQ0 = (One << IRQE) /* \_SB_.PCI0.EIO_.LNKE._CRS.IRQE */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKE.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQE)
                            PIRE = IRQE /* \_SB_.PCI0.EIO_.LNKE._SRS.IRQE */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRE = Zero
                    }
                }

                Device (LNKF)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x06)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y19)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKF._Y19._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKF.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRF)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKF._Y19._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRF, IRQF)
                        If (IRQF)
                        {
                            IRQ0 = (One << IRQF) /* \_SB_.PCI0.EIO_.LNKF._CRS.IRQF */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKF.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQF)
                            PIRF = IRQF /* \_SB_.PCI0.EIO_.LNKF._SRS.IRQF */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRF = Zero
                    }
                }

                Device (LNKG)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x07)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y1A)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKG._Y1A._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKG.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRG)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKG._Y1A._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRG, IRQG)
                        If (IRQG)
                        {
                            IRQ0 = (One << IRQG) /* \_SB_.PCI0.EIO_.LNKG._CRS.IRQG */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKG.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQG)
                            PIRG = IRQG /* \_SB_.PCI0.EIO_.LNKG._SRS.IRQG */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRG = Zero
                    }
                }

                Device (LNKH)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x08)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y1B)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKH._Y1B._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKH.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRH)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKH._Y1B._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRH, IRQH)
                        If (IRQH)
                        {
                            IRQ0 = (One << IRQH) /* \_SB_.PCI0.EIO_.LNKH._CRS.IRQH */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKH.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQH)
                            PIRH = IRQH /* \_SB_.PCI0.EIO_.LNKH._SRS.IRQH */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRH = Zero
                    }
                }

                Device (LNKU)
                {
                    Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
                    Name (_UID, 0x09)  // _UID: Unique ID
                    Name (RSRC, ResourceTemplate ()
                    {
                        IRQ (Level, ActiveLow, Shared, _Y1C)
                            {}
                    })
                    Method (_PRS, 0, NotSerialized)  // _PRS: Possible Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKU._Y1C._INT, IRQ0)  // _INT: Interrupts
                        IRQ0 = IRQF /* \IRQF */
                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKU.RSRC */
                    }

                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        If (PIRU)
                        {
                            Return (0x0B)
                        }
                        Else
                        {
                            Return (0x09)
                        }
                    }

                    Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
                    {
                        CreateWordField (RSRC, \_SB.PCI0.EIO.LNKU._Y1C._INT, IRQ0)  // _INT: Interrupts
                        CreateByteField (CVPI, PIRU, IRQU)
                        If (IRQU)
                        {
                            IRQ0 = (One << IRQU) /* \_SB_.PCI0.EIO_.LNKU._CRS.IRQU */
                        }
                        Else
                        {
                            IRQ0 = Zero
                        }

                        Return (RSRC) /* \_SB_.PCI0.EIO_.LNKU.RSRC */
                    }

                    Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
                    {
                        CreateWordField (Arg0, 0x01, IRQ0)
                        If (FindSetRightBit (IRQ0, Local0))
                        {
                            Local0--
                            CreateByteField (CVIP, Local0, IRQU)
                            PIRU = IRQU /* \_SB_.PCI0.EIO_.LNKU._SRS.IRQU */
                        }
                    }

                    Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
                    {
                        PIRU = Zero
                    }
                }
            }

            Device (USB)
            {
                Name (_ADR, 0x00020000)  // _ADR: Address
                Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
                {
                    USBP
                })
                Name (_PR1, Package (0x01)  // _PR1: Power Resources for D1
                {
                    USBP
                })
                Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
                {
                    USBP
                })
                PowerResource (USBP, 0x01, 0x0000)
                {
                    Name (RSTA, 0x01)
                    Method (_STA, 0, NotSerialized)  // _STA: Status
                    {
                        Return (RSTA) /* \_SB_.PCI0.USB_.USBP.RSTA */
                    }

                    Method (_ON, 0, NotSerialized)  // _ON_: Power On
                    {
                        RSTA = One
                    }

                    Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
                    {
                        RSTA = Zero
                    }
                }
            }

            Device (IDE)
            {
                Name (_ADR, 0x000F0000)  // _ADR: Address
            }

            Device (AUD)
            {
                Name (_ADR, 0x00040000)  // _ADR: Address
            }

            Device (VGA)
            {
                Name (_ADR, 0x00140000)  // _ADR: Address
                Scope (\)
                {
                    Name (DISF, One)
                    Name (HKYF, Zero)
                    Name (WLCD, Zero)
                    Name (WCRT, Zero)
                    Name (WTV, Zero)
                }

                Method (PHTK, 0, NotSerialized)
                {
                    DVID = (DISF ^ One)
                }

                Method (AHTK, 0, NotSerialized)
                {
                    If ((DISF == Zero))
                    {
                        If ((DVID & 0x80))
                        {
                            CHGD ()
                        }
                        ElseIf ((DVID & 0x40))
                        {
                            CHGT ()
                        }
                    }
                }

                Method (CHGD, 0, NotSerialized)
                {
                    If (!ACRT)
                    {
                        Local0 = One
                    }
                    Else
                    {
                        Local0 = ((((CCRT << 0x01) | CLCD) + One) & 
                            0x03)
                        If (!Local0)
                        {
                            Local0 = One
                        }
                    }

                    WLCD = (Local0 & One)
                    WCRT = ((Local0 & 0x02) >> 0x01)
                    WTV = (CTV & ATV) /* \ATV_ */
                    HKYF = 0x80
                    Notify (VGA, 0x80) // Status Change
                }

                Method (CHGT, 0, NotSerialized)
                {
                    WLCD = CLCD /* \CLCD */
                    WCRT = (CCRT & ACRT) /* \ACRT */
                    WTV = ((CTV ^ One) & ATV) /* \ATV_ */
                    If ((WTV | (WCRT | WLCD)))
                    {
                        HKYF = Zero
                        Notify (VGA, 0x80) // Status Change
                    }
                }

                Method (ADJD, 0, NotSerialized)
                {
                    DVID = (HKYF | (((WTV << 0x02) | (WCRT << 0x01
                        )) | WLCD))
                    CMD = 0x8E
                    SSMI = Zero
                }

                Method (_DOS, 1, NotSerialized)  // _DOS: Disable Output Switching
                {
                    DISF = Arg0
                }

                Method (_DOD, 0, NotSerialized)  // _DOD: Display Output Devices
                {
                    Return (Package (0x03)
                    {
                        0x00010100, 
                        0x00010110, 
                        0x00010200
                    })
                }

                Device (CRT)
                {
                    Method (_ADR, 0, NotSerialized)  // _ADR: Address
                    {
                        Return (0x0100)
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        Return ((0x0D | ((ACRT << 0x04) | (CCRT << 0x01)
                            )))
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (WCRT) /* \WCRT */
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If ((Arg0 & 0x80000000))
                        {
                            ADJD ()
                        }
                    }
                }

                Device (LCD)
                {
                    Method (_ADR, 0, NotSerialized)  // _ADR: Address
                    {
                        Return (0x0110)
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        Return ((0x0D | ((ALCD << 0x04) | (CLCD << 0x01)
                            )))
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (WLCD) /* \WLCD */
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If ((Arg0 & 0x80000000))
                        {
                            ADJD ()
                        }
                    }
                }

                Device (TV)
                {
                    Method (_ADR, 0, NotSerialized)  // _ADR: Address
                    {
                        Return (0x0200)
                    }

                    Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                    {
                        Return ((0x0D | ((ATV << 0x04) | (CTV << 0x01)
                            )))
                    }

                    Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                    {
                        Return (WTV) /* \WTV_ */
                    }

                    Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                    {
                        If ((Arg0 & 0x80000000))
                        {
                            ADJD ()
                        }
                    }
                }
            }

            Device (EMB1)
            {
                Name (_ADR, 0x00120000)  // _ADR: Address
                Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
                {
                    0x0A, 
                    0x03
                })
            }

            Device (CRD0)
            {
                Name (_ADR, 0x000C0000)  // _ADR: Address
                OperationRegion (CCRD, PCI_Config, 0x40, 0x54)
                Field (CCRD, DWordAcc, NoLock, Preserve)
                {
                    Offset (0x04), 
                    CD44,   16, 
                    Offset (0x51), 
                        ,   7, 
                    RIE,    1
                }

                Method (_INI, 0, NotSerialized)  // _INI: Initialize
                {
                    CD44 = Zero
                    RIE = Zero
                }
            }
        }

        Device (PWRB)
        {
            Name (_HID, EisaId ("PNP0C0C") /* Power Button Device */)  // _HID: Hardware ID
        }

        Device (AC)
        {
            Name (_HID, "ACPI0003" /* Power Source Device */)  // _HID: Hardware ID
            Scope (\)
            {
                Name (ACPS, Ones)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                ACPS = ACPW /* \ACPW */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Method (_PSR, 0, NotSerialized)  // _PSR: Power Source
            {
                _INI ()
                If (ACPW)
                {
                    Return (One)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                \_SB
            })
            Method (ACHK, 0, NotSerialized)
            {
                Local0 = ACPW /* \ACPW */
                If ((Local0 != ACPS))
                {
                    Sleep (0x28)
                    If (Local0)
                    {
                        Notify (\_SB.AC, Zero) // Bus Check
                    }
                    Else
                    {
                        Notify (\_SB.AC, One) // Device Check
                    }

                    ACPS = Local0
                }
            }
        }

        Device (CMB1)
        {
            Name (_HID, EisaId ("PNP0C0A") /* Control Method Battery */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                \_SB
            })
            Scope (\)
            {
                Name (B1PS, Ones)
                Name (B1RS, Ones)
                Name (B1CS, Ones)
                Name (B1LS, Ones)
                Name (BIF1, Package (0x0D)
                {
                    0x01, 
                    0x00, 
                    0x00, 
                    0x01, 
                    0x2A30, 
                    0x00, 
                    0x00, 
                    0x01, 
                    0x01, 
                    "", 
                    "1", 
                    "LION", 
                    "Fujitsu"
                })
                Name (BST1, Package (0x04){})
            }

            Method (MKWD, 2, NotSerialized)
            {
                If ((Arg1 & 0x80))
                {
                    Local0 = (0xFFFF0000 | Arg0)
                    Local0 |= (Arg1 << 0x08)
                    Local0 = (Zero - Local0)
                }
                Else
                {
                    Local0 = Arg0
                    Local0 |= (Arg1 << 0x08)
                }

                Return (Local0)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                B1PS = B1P /* \B1P_ */
                B1RS = B1CP /* \B1CP */
                B1CS = B1C /* \B1C_ */
                B1LS = MKWD (B1LL, B1LH)
            }

            Method (_BIF, 0, NotSerialized)  // _BIF: Battery Information
            {
                CreateByteField (BIDT, B1ID, B1IX)
                BIF1 [One] = DerefOf (BDCT [B1IX])
                BIF1 [0x09] = DerefOf (BMNT [B1IX])
                BIF1 [0x02] = MKWD (B1LL, B1LH)
                Return (BIF1) /* \BIF1 */
            }

            Method (_BST, 0, NotSerialized)  // _BST: Battery Status
            {
                _INI ()
                Local0 = Zero
                If (B1P)
                {
                    If (B1C)
                    {
                        Local0 |= 0x02
                    }
                    Else
                    {
                        Local0 |= One
                    }

                    If ((B1CP <= One))
                    {
                        Local0 |= 0x04
                    }
                }

                Local1 = MKWD (B1CL, B1CH)
                Divide ((B1CP * MKWD (B1LL, B1LH)), 0x03E8, Local4, Local2)
                If (Local4)
                {
                    Local2++
                }

                Local2 *= 0x0A
                Local3 = MKWD (B1VL, B1VH)
                BST1 [Zero] = Local0
                BST1 [One] = Local1
                BST1 [0x02] = Local2
                BST1 [0x03] = Local3
                Return (BST1) /* \BST1 */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (B1P)
                {
                    Return (0x1F)
                }

                Return (0x0F)
            }

            Method (BCHK, 0, NotSerialized)
            {
                If ((B1P != B1PS))
                {
                    If (B1P)
                    {
                        Notify (\_SB.CMB1, Zero) // Bus Check
                    }
                    Else
                    {
                        Notify (\_SB.CMB1, One) // Device Check
                    }

                    B1PS = B1P /* \B1P_ */
                }

                If (B1PS)
                {
                    Local0 = MKWD (B1LL, B1LH)
                    If ((Local0 != B1LS))
                    {
                        Notify (\_SB.CMB1, 0x81) // Information Change
                    }

                    If (((B1C != B1CS) || (B1CP != B1RS)))
                    {
                        Notify (\_SB.CMB1, 0x80) // Status Change
                    }

                    B1LS = Local0
                    B1CS = B1C /* \B1C_ */
                    B1RS = B1CP /* \B1CP */
                }
            }
        }

        Device (LID)
        {
            Name (_HID, EisaId ("PNP0C0D") /* Lid Device */)  // _HID: Hardware ID
            Method (_LID, 0, NotSerialized)  // _LID: Lid Status
            {
                Return (SRE2) /* \SRE2 */
            }

            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x02, 
                0x04
            })
            Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
            {
                If (Arg0)
                {
                    ERE2 = One
                }
                Else
                {
                    ERE2 = Zero
                }
            }
        }
    }

    Scope (_GPE)
    {
        Method (_L02, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.LID, 0x80) // Status Change
        }

        Method (_L03, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Local0 = SSF0 /* \SSF0 */
            SSF0 = Local0
            Local0 &= ~SSM0
            Local1 = SSF1 /* \SSF1 */
            SSF1 = Local1
            Local1 &= ~SSM1
            Local2 = SSF2 /* \SSF2 */
            SSF2 = Local2
            Local2 &= ~SSM2
            If ((Local2 & 0x10))
            {
                \_SB.AC.ACHK ()
                \_SB.CMB1.BCHK ()
            }

            If ((Local1 & 0x40))
            {
                \_SB.PCI0.VGA.PHTK ()
                CMD = 0x80
                SSMI = Zero
                \_SB.PCI0.VGA.AHTK ()
                If (AHKF)
                {
                    Notify (\_SB.PCI0.EIO.FJEX, 0x80) // Status Change
                }
            }

            If (WAPB)
            {
                Notify (\_SB.PWRB, 0x02) // Device Wake
                WAPB = Zero
                ERE3 = Zero
            }
        }

        Method (_L09, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.PCI0, 0x02) // Device Wake
        }

        Method (_L0A, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
        }

        Method (_L30, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If ((LRON == 0x01))
            {
                If ((THST == Zero))
                {
                    LRRV = 0x04
                    LREN = 0x01
                    THLE = Zero
                    THHE = 0x01
                    IO80 = 0x88
                }
                Else
                {
                    LREN = Zero
                    THLE = 0x01
                    THHE = Zero
                    IO80 = 0x00
                }
            }
        }
    }

    Name (_S0, Package (0x04)  // _S0_: S0 System State
    {
        0x00, 
        0x00, 
        0x00, 
        0x00
    })
    Name (_S3, Package (0x04)  // _S3_: S3 System State
    {
        0x06, 
        0x06, 
        0x00, 
        0x00
    })
    Name (_S4, Package (0x04)  // _S4_: S4 System State
    {
        0x07, 
        0x07, 
        0x00, 
        0x00
    })
    Name (_S5, Package (0x04)  // _S5_: S5 System State
    {
        0x07, 
        0x07, 
        0x00, 
        0x00
    })
    Method (_PTS, 1, NotSerialized)  // _PTS: Prepare To Sleep
    {
        If (((Arg0 >= One) && (Arg0 <= 0x04)))
        {
            BCTL = 0x6D
            While ((BCTL & One))
            {
                Sleep (One)
            }

            CMD = 0x81
            SSMI = Zero
            CMD = 0x88
            SSMI = Zero
            CMD = 0x8F
            SSMI = Zero
        }

        If ((Arg0 == 0x03))
        {
            VSTB = Zero
        }
        Else
        {
            VSTB = One
        }

        If ((Arg0 != 0x05))
        {
            EFE2 = Zero
        }

        If ((Arg0 >= 0x03))
        {
            APAC = 0x9F
            APAE = One
        }

        If ((Arg0 == One))
        {
            G3P0 &= 0xBF
            G3C0 |= 0x40
        }

        WAPB = Zero
    }

    Method (_WAK, 1, NotSerialized)  // _WAK: Wake
    {
        If ((Arg0 == One))
        {
            G3P0 |= 0x40
            G3C0 |= 0x40
        }

        If (((Arg0 == One) || (Arg0 == 0x03)))
        {
            CMD = 0x83
            SSMI = Zero
        }

        If (WAPB)
        {
            ERE3 = One
            ERE3 = Zero
        }

        EFE2 = One
        Return (Zero)
    }
}

