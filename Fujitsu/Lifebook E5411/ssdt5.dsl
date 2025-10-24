/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt5.dat, Thu Mar 14 20:46:53 2024
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000E9B (3739)
 *     Revision         0x02
 *     Checksum         0x8D
 *     OEM ID           "INSYDE"
 *     OEM Table ID     "UsbCTabl"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160422 (538313762)
 */
DefinitionBlock ("", "SSDT", 2, "INSYDE", "UsbCTabl", 0x00001000)
{
    External (_SB_.PC00.LPCB.EC__.UCMD, MethodObj)    // 1 Arguments
    External (_SB_.PCI0.LPCB.ESPI, UnknownObj)
    External (_SB_.PCI0.LPCB.H_EC.PDDT, UnknownObj)
    External (_SB_.PCI0.LPCB.H_EC.PDPN, UnknownObj)
    External (_SB_.PCI0.LPCB.H_EC.PDVB, UnknownObj)
    External (ADBG, MethodObj)    // 1 Arguments
    External (CCI0, FieldUnitObj)
    External (CCI1, FieldUnitObj)
    External (CCI2, FieldUnitObj)
    External (CCI3, FieldUnitObj)
    External (CTL0, FieldUnitObj)
    External (CTL1, FieldUnitObj)
    External (CTL2, FieldUnitObj)
    External (CTL3, FieldUnitObj)
    External (CTL4, FieldUnitObj)
    External (CTL5, FieldUnitObj)
    External (CTL6, FieldUnitObj)
    External (CTL7, FieldUnitObj)
    External (DBGF, FieldUnitObj)
    External (DBUP, FieldUnitObj)
    External (ECOK, IntObj)
    External (ECUM, FieldUnitObj)
    External (MGI0, FieldUnitObj)
    External (MGI1, FieldUnitObj)
    External (MGI2, FieldUnitObj)
    External (MGI3, FieldUnitObj)
    External (MGI4, FieldUnitObj)
    External (MGI5, FieldUnitObj)
    External (MGI6, FieldUnitObj)
    External (MGI7, FieldUnitObj)
    External (MGI8, FieldUnitObj)
    External (MGI9, FieldUnitObj)
    External (MGIA, FieldUnitObj)
    External (MGIB, FieldUnitObj)
    External (MGIC, FieldUnitObj)
    External (MGID, FieldUnitObj)
    External (MGIE, FieldUnitObj)
    External (MGIF, FieldUnitObj)
    External (MGO0, FieldUnitObj)
    External (MGO1, FieldUnitObj)
    External (MGO2, FieldUnitObj)
    External (MGO3, FieldUnitObj)
    External (MGO4, FieldUnitObj)
    External (MGO5, FieldUnitObj)
    External (MGO6, FieldUnitObj)
    External (MGO7, FieldUnitObj)
    External (MGO8, FieldUnitObj)
    External (MGO9, FieldUnitObj)
    External (MGOA, FieldUnitObj)
    External (MGOB, FieldUnitObj)
    External (MGOC, FieldUnitObj)
    External (MGOD, FieldUnitObj)
    External (MGOE, FieldUnitObj)
    External (MGOF, FieldUnitObj)
    External (MPLD, MethodObj)    // 2 Arguments
    External (TBTS, UnknownObj)
    External (TP1D, UnknownObj)
    External (TP1P, UnknownObj)
    External (TP1T, UnknownObj)
    External (TP2D, UnknownObj)
    External (TP2P, UnknownObj)
    External (TP2T, UnknownObj)
    External (TP3D, UnknownObj)
    External (TP3P, UnknownObj)
    External (TP3T, UnknownObj)
    External (TP4D, UnknownObj)
    External (TP4P, UnknownObj)
    External (TP4T, UnknownObj)
    External (TP5D, UnknownObj)
    External (TP5P, UnknownObj)
    External (TP5T, UnknownObj)
    External (TP6D, UnknownObj)
    External (TP6P, UnknownObj)
    External (TP6T, UnknownObj)
    External (TTUP, UnknownObj)
    External (UBCB, UnknownObj)
    External (UC1C, UnknownObj)
    External (UC2C, UnknownObj)
    External (UC3C, UnknownObj)
    External (UC4C, UnknownObj)
    External (UC5C, UnknownObj)
    External (UC6C, UnknownObj)
    External (UCMS, UnknownObj)
    External (UCRT, IntObj)
    External (UDGF, FieldUnitObj)
    External (UDUP, FieldUnitObj)
    External (USTC, UnknownObj)
    External (XDCE, UnknownObj)

    Scope (\_SB)
    {
        Device (UBTC)
        {
            Name (_HID, EisaId ("USBC000"))  // _HID: Hardware ID
            Name (_CID, EisaId ("PNP0CA0"))  // _CID: Compatible ID
            Name (_UID, Zero)  // _UID: Unique ID
            Name (_DDN, "USB Type C")  // _DDN: DOS Device Name
            Name (_ADR, Zero)  // _ADR: Address
            Name (CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00001000,         // Address Length
                    _Y6B)
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateDWordField (CRS, \_SB.UBTC._Y6B._BAS, CBAS)  // _BAS: Base Address
                CBAS = UBCB /* External reference */
                Return (CRS) /* \_SB_.UBTC.CRS_ */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((USTC == One))
                {
                    If ((UCMS == One))
                    {
                        Return (0x0F)
                    }
                }

                Return (Zero)
            }

            Method (RUCC, 2, Serialized)
            {
                Switch (ToInteger (Arg0))
                {
                    Case (One)
                    {
                        If ((Arg1 == One))
                        {
                            Return (\_SB.UBTC.CR01._UPC ())
                        }
                        Else
                        {
                            Return (\_SB.UBTC.CR01._PLD ())
                        }
                    }
                    Case (0x02)
                    {
                        If ((Arg1 == One))
                        {
                            Return (\_SB.UBTC.CR02._UPC ())
                        }
                        Else
                        {
                            Return (\_SB.UBTC.CR02._PLD ())
                        }
                    }
                    Case (0x03)
                    {
                        If ((Arg1 == One))
                        {
                            Return (\_SB.UBTC.CR03._UPC ())
                        }
                        Else
                        {
                            Return (\_SB.UBTC.CR03._PLD ())
                        }
                    }
                    Case (0x04)
                    {
                        If ((Arg1 == One))
                        {
                            Return (\_SB.UBTC.CR04._UPC ())
                        }
                        Else
                        {
                            Return (\_SB.UBTC.CR04._PLD ())
                        }
                    }
                    Case (0x05)
                    {
                        If ((Arg1 == One))
                        {
                            Return (\_SB.UBTC.CR05._UPC ())
                        }
                        Else
                        {
                            Return (\_SB.UBTC.CR05._PLD ())
                        }
                    }
                    Case (0x06)
                    {
                        If ((Arg1 == One))
                        {
                            Return (\_SB.UBTC.CR06._UPC ())
                        }
                        Else
                        {
                            Return (\_SB.UBTC.CR06._PLD ())
                        }
                    }
                    Default
                    {
                        If ((Arg1 == One))
                        {
                            Return (TUPC (Zero))
                        }
                        Else
                        {
                            Return (TPLD (Zero, Zero))
                        }
                    }

                }
            }

            Method (FPMN, 1, Serialized)
            {
                Switch (ToInteger (Arg0))
                {
                    Case (One)
                    {
                        Local0 = (TP1D >> One)
                        Local0 &= 0x03
                        Local1 = (TP1D & One)
                        Local2 = TP1P /* External reference */
                        Local3 = TP1T /* External reference */
                    }
                    Case (0x02)
                    {
                        Local0 = (TP2D >> One)
                        Local0 &= 0x03
                        Local1 = (TP2D & One)
                        Local2 = TP2P /* External reference */
                        Local3 = TP2T /* External reference */
                    }
                    Case (0x03)
                    {
                        Local0 = (TP3D >> One)
                        Local0 &= 0x03
                        Local1 = (TP3D & One)
                        Local2 = TP3P /* External reference */
                        Local3 = TP3T /* External reference */
                    }
                    Case (0x04)
                    {
                        Local0 = (TP4D >> One)
                        Local0 &= 0x03
                        Local1 = (TP4D & One)
                        Local2 = TP4P /* External reference */
                        Local3 = TP4T /* External reference */
                    }
                    Case (0x05)
                    {
                        Local0 = (TP5D >> One)
                        Local0 &= 0x03
                        Local1 = (TP5D & One)
                        Local2 = TP5P /* External reference */
                        Local3 = TP5T /* External reference */
                    }
                    Case (0x06)
                    {
                        Local0 = (TP6D >> One)
                        Local0 &= 0x03
                        Local1 = (TP6D & One)
                        Local2 = TP6P /* External reference */
                        Local3 = TP6T /* External reference */
                    }
                    Default
                    {
                        Local0 = 0xFF
                        Local1 = Zero
                        Local2 = Zero
                        Local3 = Zero
                    }

                }

                If ((Local0 == Zero))
                {
                    Return (Local2)
                }
                ElseIf (((Local0 == One) || (Local0 == 0x02)))
                {
                    If ((Local1 == One))
                    {
                        Return (Local2)
                    }
                    Else
                    {
                        Return (Local3)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (TPLD, 2, Serialized)
            {
                Name (PCKG, Package (0x01)
                {
                    Buffer (0x10){}
                })
                CreateField (DerefOf (PCKG [Zero]), Zero, 0x07, REV)
                REV = One
                CreateField (DerefOf (PCKG [Zero]), 0x40, One, VISI)
                VISI = Arg0
                CreateField (DerefOf (PCKG [Zero]), 0x57, 0x08, GPOS)
                GPOS = Arg1
                CreateField (DerefOf (PCKG [Zero]), 0x4A, 0x04, SHAP)
                SHAP = One
                CreateField (DerefOf (PCKG [Zero]), 0x20, 0x10, WID)
                WID = 0x08
                CreateField (DerefOf (PCKG [Zero]), 0x30, 0x10, HGT)
                HGT = 0x03
                Return (PCKG) /* \_SB_.UBTC.TPLD.PCKG */
            }

            Method (TUPC, 1, Serialized)
            {
                Name (PCKG, Package (0x04)
                {
                    One, 
                    Zero, 
                    Zero, 
                    Zero
                })
                PCKG [One] = Arg0
                Return (PCKG) /* \_SB_.UBTC.TUPC.PCKG */
            }

            If ((TTUP >= One))
            {
                Device (CR01)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        If (TP1P)
                        {
                            Return (MPLD (TP1P, One))
                        }
                        Else
                        {
                            Return (MPLD (0x81, One))
                        }
                    }

                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0x09))
                    }
                }
            }

            If ((TTUP >= 0x02))
            {
                Device (CR02)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        If (TP2P)
                        {
                            Return (MPLD (TP2P, One))
                        }
                        Else
                        {
                            Return (MPLD (0x82, One))
                        }
                    }

                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0x09))
                    }
                }
            }

            If ((TTUP >= 0x03))
            {
                Device (CR03)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        If (TP3P)
                        {
                            Return (MPLD (TP3P, One))
                        }
                        Else
                        {
                            Return (MPLD (0x83, One))
                        }
                    }

                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0x09))
                    }
                }
            }

            If ((TTUP >= 0x04))
            {
                Device (CR04)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        If (TP4P)
                        {
                            Return (MPLD (TP4P, One))
                        }
                        Else
                        {
                            Return (MPLD (0x84, One))
                        }
                    }

                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0x09))
                    }
                }
            }

            If ((TTUP >= 0x05))
            {
                Device (CR05)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        If (TP5P)
                        {
                            Return (MPLD (TP5P, One))
                        }
                        Else
                        {
                            Return (MPLD (0x85, One))
                        }
                    }

                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0x09))
                    }
                }
            }

            If ((TTUP >= 0x06))
            {
                Device (CR06)
                {
                    Name (_ADR, Zero)  // _ADR: Address
                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        If (TP6P)
                        {
                            Return (MPLD (TP6P, One))
                        }
                        Else
                        {
                            Return (MPLD (0x86, One))
                        }
                    }

                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0x09))
                    }
                }
            }

            OperationRegion (USBC, SystemMemory, UBCB, 0x38)
            Field (USBC, ByteAcc, Lock, Preserve)
            {
                VER1,   8, 
                VER2,   8, 
                RSV1,   8, 
                RSV2,   8, 
                CCI0,   8, 
                CCI1,   8, 
                CCI2,   8, 
                CCI3,   8, 
                CTL0,   8, 
                CTL1,   8, 
                CTL2,   8, 
                CTL3,   8, 
                CTL4,   8, 
                CTL5,   8, 
                CTL6,   8, 
                CTL7,   8, 
                MGI0,   8, 
                MGI1,   8, 
                MGI2,   8, 
                MGI3,   8, 
                MGI4,   8, 
                MGI5,   8, 
                MGI6,   8, 
                MGI7,   8, 
                MGI8,   8, 
                MGI9,   8, 
                MGIA,   8, 
                MGIB,   8, 
                MGIC,   8, 
                MGID,   8, 
                MGIE,   8, 
                MGIF,   8, 
                MGO0,   8, 
                MGO1,   8, 
                MGO2,   8, 
                MGO3,   8, 
                MGO4,   8, 
                MGO5,   8, 
                MGO6,   8, 
                MGO7,   8, 
                MGO8,   8, 
                MGO9,   8, 
                MGOA,   8, 
                MGOB,   8, 
                MGOC,   8, 
                MGOD,   8, 
                MGOE,   8, 
                MGOF,   8
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                If ((Arg0 == ToUUID ("6f8398c2-7ca4-11e4-ad36-631042b5008f") /* Unknown UUID */))
                {
                    Switch (ToInteger (Arg2))
                    {
                        Case (Zero)
                        {
                            Return (Buffer (One)
                            {
                                 0x0F                                             // .
                            })
                        }
                        Case (One)
                        {
                            If (\ECOK)
                            {
                                \MGO0 = \_SB.UBTC.MGO0
                                \MGO1 = \_SB.UBTC.MGO1
                                \MGO2 = \_SB.UBTC.MGO2
                                \MGO3 = \_SB.UBTC.MGO3
                                \MGO4 = \_SB.UBTC.MGO4
                                \MGO5 = \_SB.UBTC.MGO5
                                \MGO6 = \_SB.UBTC.MGO6
                                \MGO7 = \_SB.UBTC.MGO7
                                \MGO8 = \_SB.UBTC.MGO8
                                \MGO9 = \_SB.UBTC.MGO9
                                \MGOA = \_SB.UBTC.MGOA
                                \MGOB = \_SB.UBTC.MGOB
                                \MGOC = \_SB.UBTC.MGOC
                                \MGOD = \_SB.UBTC.MGOD
                                \MGOE = \_SB.UBTC.MGOE
                                \MGOF = \_SB.UBTC.MGOF
                                \CTL0 = \_SB.UBTC.CTL0
                                \CTL1 = \_SB.UBTC.CTL1
                                \CTL2 = \_SB.UBTC.CTL2
                                \CTL3 = \_SB.UBTC.CTL3
                                \CTL4 = \_SB.UBTC.CTL4
                                \CTL5 = \_SB.UBTC.CTL5
                                \CTL6 = \_SB.UBTC.CTL6
                                \CTL7 = \_SB.UBTC.CTL7
                                If (\_SB.PC00.LPCB.EC.UCMD (One)){}
                            }

                            ADBG ("OPM write to EC")
                        }
                        Case (0x02)
                        {
                            If (\ECOK)
                            {
                                If (\_SB.PC00.LPCB.EC.UCMD (Zero)){}
                                Else
                                {
                                    \_SB.UBTC.MGI0 = \MGI0 /* External reference */
                                    \_SB.UBTC.MGI1 = \MGI1 /* External reference */
                                    \_SB.UBTC.MGI2 = \MGI2 /* External reference */
                                    \_SB.UBTC.MGI3 = \MGI3 /* External reference */
                                    \_SB.UBTC.MGI4 = \MGI4 /* External reference */
                                    \_SB.UBTC.MGI5 = \MGI5 /* External reference */
                                    \_SB.UBTC.MGI6 = \MGI6 /* External reference */
                                    \_SB.UBTC.MGI7 = \MGI7 /* External reference */
                                    \_SB.UBTC.MGI8 = \MGI8 /* External reference */
                                    \_SB.UBTC.MGI9 = \MGI9 /* External reference */
                                    \_SB.UBTC.MGIA = \MGIA /* External reference */
                                    \_SB.UBTC.MGIB = \MGIB /* External reference */
                                    \_SB.UBTC.MGIC = \MGIC /* External reference */
                                    \_SB.UBTC.MGID = \MGID /* External reference */
                                    \_SB.UBTC.MGIE = \MGIE /* External reference */
                                    \_SB.UBTC.MGIF = \MGIF /* External reference */
                                    \_SB.UBTC.CCI0 = \CCI0 /* External reference */
                                    \_SB.UBTC.CCI1 = \CCI1 /* External reference */
                                    \_SB.UBTC.CCI2 = \CCI2 /* External reference */
                                    \_SB.UBTC.CCI3 = \CCI3 /* External reference */
                                }
                            }

                            ADBG ("OPM read to EC")
                        }
                        Case (0x03)
                        {
                            ADBG ("xDCI FN EN/DIS Status")
                            Return (XDCE) /* External reference */
                        }

                    }
                }

                Return (Buffer (One)
                {
                     0x00                                             // .
                })
            }
        }
    }
}

