/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt12.dat, Thu Mar 14 20:46:52 2024
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000001A4 (420)
 *     Revision         0x02
 *     Checksum         0xEB
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "Gabi0002"
 *     OEM Revision     0x00000002 (2)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160422 (538313762)
 */
DefinitionBlock ("", "SSDT", 2, "FUJ   ", "Gabi0002", 0x00000002)
{
    External (_SB_.GBSM, MethodObj)    // 0 Arguments

    Scope (\_SB)
    {
        Name (\FJGP, 0x2FA2EF18)
        Name (\FJGB, 0x2FA2EF98)
        Device (FJGI)
        {
            Name (_HID, EisaId ("FUJ0430"))  // _HID: Hardware ID
            Name (_HRV, One)  // _HRV: Hardware Revision
            OperationRegion (GABP, SystemMemory, FJGP, 0x20)
            Field (GABP, AnyAcc, NoLock, Preserve)
            {
                CRRB,   192, 
                SYNC,   32, 
                SIGN,   32
            }

            OperationRegion (GACB, SystemMemory, FJGB, 0x0C)
            Field (GACB, AnyAcc, NoLock, Preserve)
            {
                GCBA,   64, 
                GCBS,   32
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                If ((Arg0 == ToUUID ("6ab81a65-1149-4c2b-b0ef-a83e13f282f0") /* Unknown UUID */))
                {
                    Switch (ToInteger (Arg2))
                    {
                        Case (Zero)
                        {
                            Switch (ToInteger (Arg1))
                            {
                                Case (Zero)
                                {
                                    Return (Buffer (One)
                                    {
                                         0x07                                             // .
                                    })
                                }
                                Default
                                {
                                    Return (Buffer (One)
                                    {
                                         0x00                                             // .
                                    })
                                }

                            }
                        }
                        Case (One)
                        {
                            Switch (ToInteger (Arg1))
                            {
                                Case (Zero)
                                {
                                    CRRB = Arg3
                                    SYNC = Zero
                                    SIGN = 0x47414241
                                    Local0 = Zero
                                    GBSM ()
                                    While ((SYNC == Zero))
                                    {
                                        Sleep (One)
                                        Local0++
                                        If ((Local0 >= 0x1388))
                                        {
                                            Return (Ones)
                                        }
                                    }

                                    Return (Zero)
                                }
                                Default
                                {
                                    Return (Ones)
                                }

                            }
                        }
                        Case (0x02)
                        {
                            Switch (ToInteger (Arg1))
                            {
                                Case (Zero)
                                {
                                    Return (FJGB) /* \FJGB */
                                }
                                Default
                                {
                                    Return (Ones)
                                }

                            }
                        }
                        Default
                        {
                            Return (Ones)
                        }

                    }
                }
            }
        }
    }
}

