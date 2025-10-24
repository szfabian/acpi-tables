/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt4.dat, Sun Mar 10 15:29:38 2024
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000007EC (2028)
 *     Revision         0x02
 *     Checksum         0x31
 *     OEM ID           "INTEL "
 *     OEM Table ID     "UsbCTabl"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 2, "INTEL ", "UsbCTabl", 0x00001000)
{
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
    External (TCTP, FieldUnitObj)
    External (UBCB, UnknownObj)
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
                    _Y3C)
            })
            Device (CR01)
            {
                Name (_ADR, Zero)  // _ADR: Address
                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    If ((USTC == One))
                    {
                        Return (MPLD (One, One))
                    }
                }
            }

            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateDWordField (CRS, \_SB.UBTC._Y3C._BAS, CBAS)  // _BAS: Base Address
                CBAS = UBCB /* External reference */
                Return (CRS) /* \_SB_.UBTC.CRS_ */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((USTC == One))
                {
                    Return (0x0F)
                }

                Return (Zero)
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
                            If ((TCTP == One))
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
                                    \ECUM = 0xC1
                                    Local0 = Zero
                                    While ((\ECUM && (Local0 < 0x64)))
                                    {
                                        Sleep (One)
                                        Local0++
                                    }

                                    If ((Local0 >= 0x64)){}
                                }
                            }
                            Else
                            {
                            }
                        }
                        Case (0x02)
                        {
                            If ((TCTP == One))
                            {
                                If (\ECOK)
                                {
                                    \ECUM = 0xC2
                                    Local0 = Zero
                                    While ((\ECUM && (Local0 < 0x64)))
                                    {
                                        Sleep (One)
                                        Local0++
                                    }

                                    If ((Local0 >= 0x64)){}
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
                            }
                            Else
                            {
                            }
                        }
                        Case (0x03)
                        {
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

