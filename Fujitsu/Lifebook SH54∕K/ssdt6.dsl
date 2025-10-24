/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt6.dat
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000059B (1435)
 *     Revision         0x01
 *     Checksum         0x22
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "SataAhci"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20061109 (537268489)
 */
DefinitionBlock ("", "SSDT", 1, "FUJ   ", "SataAhci", 0x00000001)
{
    External (_SB_.PCI0.SAT0, DeviceObj)
    External (BPIR, UnknownObj)
    External (BPST, UnknownObj)
    External (BY1C, UnknownObj)
    External (DPCS, UnknownObj)
    External (ODEF, IntObj)
    External (ZPOC, UnknownObj)
    External (ZPOD, IntObj)
    External (ZPOF, UnknownObj)

    Scope (\_SB.PCI0.SAT0)
    {
        Name (P2MN, Buffer (0x28){})
        Name (P2MF, Zero)
        Device (PRT0)
        {
            Name (_ADR, 0xFFFF)  // _ADR: Address
            Name (SATS, Zero)
            Name (GBU0, Buffer (0x0E)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xF5, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (_SDD, 1, NotSerialized)  // _SDD: Set Device Data
            {
                CreateByteField (GBU0, 0x06, GB06)
                CreateByteField (GBU0, 0x07, GB07)
                CreateByteField (GBU0, 0x0C, GB0C)
                CreateByteField (GBU0, 0x0D, GB0D)
                If ((SizeOf (Arg0) == 0x0200))
                {
                    CreateWordField (Arg0, 0x0100, SST0)
                    If (!(SST0 & One))
                    {
                        GB06 = Zero
                    }

                    CreateWordField (Arg0, 0xA6, DCO0)
                    If ((DCO0 & 0x0800))
                    {
                        GB0D = 0xB1
                        GB07 = 0xC1
                        GB0C = 0xA0
                    }
                }
            }

            Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
            {
                Return (GBU0) /* \_SB_.PCI0.SAT0.PRT0.GBU0 */
            }

            Method (_PS0, 0, NotSerialized)  // _PS0: Power State 0
            {
                If ((SATS == 0x03))
                {
                    Sleep (0x012C)
                }

                SATS = Zero
            }

            Method (_PS3, 0, NotSerialized)  // _PS3: Power State 3
            {
                SATS = 0x03
            }

            Method (_PSC, 0, NotSerialized)  // _PSC: Power State Current
            {
                Return (SATS) /* \_SB_.PCI0.SAT0.PRT0.SATS */
            }
        }

        Device (PRT1)
        {
            Name (_ADR, 0x0001FFFF)  // _ADR: Address
            Name (GBU1, Buffer (0x0E)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xF5, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (_SDD, 1, NotSerialized)  // _SDD: Set Device Data
            {
                CreateByteField (GBU1, 0x06, GB16)
                CreateByteField (GBU1, 0x07, GB17)
                CreateByteField (GBU1, 0x0C, GB1C)
                CreateByteField (GBU1, 0x0D, GB1D)
                If ((SizeOf (Arg0) == 0x0200))
                {
                    CreateWordField (Arg0, 0x0100, SST1)
                    If (!(SST1 & One))
                    {
                        GB16 = Zero
                    }

                    CreateWordField (Arg0, 0xA6, DCO1)
                    If ((DCO1 & 0x0800))
                    {
                        GB1D = 0xB1
                        GB17 = 0xC1
                        GB1C = 0xA0
                    }
                }
            }

            Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
            {
                Return (GBU1) /* \_SB_.PCI0.SAT0.PRT1.GBU1 */
            }
        }

        Device (PRT2)
        {
            Name (_ADR, 0x0002FFFF)  // _ADR: Address
            Name (GBU2, Buffer (0x0E)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xF5, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (_SDD, 1, NotSerialized)  // _SDD: Set Device Data
            {
                CreateByteField (GBU2, 0x06, GB26)
                CreateByteField (GBU2, 0x07, GB27)
                CreateByteField (GBU2, 0x0C, GB2C)
                CreateByteField (GBU2, 0x0D, GB2D)
                If ((SizeOf (Arg0) == 0x0200))
                {
                    CreateField (Arg0, 0x01B0, 0x0140, MBUF)
                    P2MN = MBUF /* \_SB_.PCI0.SAT0.PRT2._SDD.MBUF */
                    P2MF = One
                    CreateWordField (Arg0, 0x0100, SST2)
                    If (!(SST2 & One))
                    {
                        GB26 = Zero
                    }

                    CreateWordField (Arg0, 0xA6, DCO2)
                    If ((DCO2 & 0x0800))
                    {
                        GB2D = 0xB1
                        GB27 = 0xC1
                        GB2C = 0xA0
                    }
                }
            }

            Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
            {
                Return (GBU2) /* \_SB_.PCI0.SAT0.PRT2.GBU2 */
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                Name (_T_1, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                If ((Arg0 == ToUUID ("bdfaef30-aebb-11de-8a39-0800200c9a66") /* Unknown UUID */))
                {
                    _T_0 = ToInteger (Arg2)
                    If ((_T_0 == Zero))
                    {
                        _T_1 = ToInteger (Arg1)
                        If ((_T_1 == One))
                        {
                            If (ZPOD)
                            {
                                Return (Buffer (One)
                                {
                                     0x0F                                             // .
                                })
                            }
                            Else
                            {
                                Return (Buffer (One)
                                {
                                     0x00                                             // .
                                })
                            }
                        }
                        Else
                        {
                            Return (Buffer (One)
                            {
                                 0x00                                             // .
                            })
                        }
                    }
                    ElseIf ((_T_0 == One))
                    {
                        Return (One)
                    }
                    ElseIf ((_T_0 == 0x02))
                    {
                        ZPOC = Zero
                        BPST = One
                        BPIR = 0x02
                        Return (One)
                    }
                    ElseIf ((_T_0 == 0x03))
                    {
                        ZPOF = Zero
                        If (ODEF)
                        {
                            If (!DPCS)
                            {
                                If (!BY1C)
                                {
                                    ZPOC = One
                                    BPIR = Zero
                                }
                            }
                        }

                        Return (One)
                    }
                    Else
                    {
                        Return (Zero)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }
        }

        Device (PRT3)
        {
            Name (_ADR, 0x0003FFFF)  // _ADR: Address
            Name (GBU3, Buffer (0x0E)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xF5, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (_SDD, 1, NotSerialized)  // _SDD: Set Device Data
            {
                CreateByteField (GBU3, 0x06, GB36)
                CreateByteField (GBU3, 0x07, GB37)
                CreateByteField (GBU3, 0x0C, GB3C)
                CreateByteField (GBU3, 0x0D, GB3D)
                If ((SizeOf (Arg0) == 0x0200))
                {
                    CreateWordField (Arg0, 0x0100, SST3)
                    If (!(SST3 & One))
                    {
                        GB36 = Zero
                    }

                    CreateWordField (Arg0, 0xA6, DCO3)
                    If ((DCO3 & 0x0800))
                    {
                        GB3D = 0xB1
                        GB37 = 0xC1
                        GB3C = 0xA0
                    }
                }
            }

            Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
            {
                Return (GBU3) /* \_SB_.PCI0.SAT0.PRT3.GBU3 */
            }
        }

        Device (PRT4)
        {
            Name (_ADR, 0x0004FFFF)  // _ADR: Address
            Name (GBU4, Buffer (0x0E)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xF5, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (_SDD, 1, NotSerialized)  // _SDD: Set Device Data
            {
                CreateByteField (GBU4, 0x06, GB46)
                CreateByteField (GBU4, 0x07, GB47)
                CreateByteField (GBU4, 0x0C, GB4C)
                CreateByteField (GBU4, 0x0D, GB4D)
                If ((SizeOf (Arg0) == 0x0200))
                {
                    CreateWordField (Arg0, 0x0100, SST4)
                    If (!(SST4 & One))
                    {
                        GB46 = Zero
                    }

                    CreateWordField (Arg0, 0xA6, DCO4)
                    If ((DCO4 & 0x0800))
                    {
                        GB4D = 0xB1
                        GB47 = 0xC1
                        GB4C = 0xA0
                    }
                }
            }

            Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
            {
                Return (GBU4) /* \_SB_.PCI0.SAT0.PRT4.GBU4 */
            }
        }

        Device (PRT5)
        {
            Name (_ADR, 0x0005FFFF)  // _ADR: Address
            Name (GBU5, Buffer (0x0E)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0xA0, 0xF5, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00               // ......
            })
            Method (_SDD, 1, NotSerialized)  // _SDD: Set Device Data
            {
                CreateByteField (GBU5, 0x06, GB56)
                CreateByteField (GBU5, 0x07, GB57)
                CreateByteField (GBU5, 0x0C, GB5C)
                CreateByteField (GBU5, 0x0D, GB5D)
                If ((SizeOf (Arg0) == 0x0200))
                {
                    CreateWordField (Arg0, 0x0100, SST5)
                    If (!(SST5 & One))
                    {
                        GB56 = Zero
                    }

                    CreateWordField (Arg0, 0xA6, DCO5)
                    If ((DCO5 & 0x0800))
                    {
                        GB5D = 0xB1
                        GB57 = 0xC1
                        GB5C = 0xA0
                    }
                }
            }

            Method (_GTF, 0, NotSerialized)  // _GTF: Get Task File
            {
                Return (GBU5) /* \_SB_.PCI0.SAT0.PRT5.GBU5 */
            }
        }
    }
}

