/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt2.dat
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000002D3 (723)
 *     Revision         0x01
 *     Checksum         0xFA
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "BayAhci2"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20061109 (537268489)
 */
DefinitionBlock ("", "SSDT", 1, "FUJ   ", "BayAhci2", 0x00000001)
{
    External (_SB_.PCI0.SAT0, DeviceObj)
    External (_SB_.PCI0.SAT0.P2MF, UnknownObj)
    External (_SB_.PCI0.SAT0.P2MN, UnknownObj)
    External (_SB_.PCI0.SAT0.PRT2, DeviceObj)
    External (BAYF, FieldUnitObj)
    External (BPIR, FieldUnitObj)
    External (BPOL, FieldUnitObj)
    External (BY1C, FieldUnitObj)
    External (BY1O, FieldUnitObj)
    External (BYPR, FieldUnitObj)
    External (CPBL, FieldUnitObj)
    External (DPCS, IntObj)
    External (GPEC, FieldUnitObj)
    External (ODEF, FieldUnitObj)
    External (PIID, FieldUnitObj)
    External (SSTA, IntObj)
    External (USBS, FieldUnitObj)
    External (ZPOC, FieldUnitObj)

    Name (BYIS, 0xFF)
    Scope (\_SB.PCI0.SAT0.PRT2)
    {
        Method (_STA, 0, NotSerialized)  // _STA: Status
        {
            If (((BY1C == Zero) && BY1O))
            {
                Return (0x0F)
            }
            Else
            {
                Return (Zero)
            }
        }

        Method (_EJ0, 1, NotSerialized)  // _EJx: Eject Device, x=0-9
        {
            BOFF ()
            Return (Zero)
        }
    }

    Scope (\_SB.PCI0.SAT0)
    {
        Method (_INI, 0, NotSerialized)  // _INI: Initialize
        {
            BPCL ()
        }

        Method (BON, 0, NotSerialized)
        {
            If (ODEF)
            {
                If ((BY1C == Zero))
                {
                    USBS = One
                    ZPOC = One
                    BPIR = Zero
                    BY1O = One
                }
            }
        }

        Method (BOFF, 0, NotSerialized)
        {
            ZPOC = Zero
            BPIR = Zero
            BY1O = Zero
            USBS = Zero
        }

        Method (EON, 0, NotSerialized)
        {
            BON ()
            If (((BY1C == Zero) && BY1O))
            {
                Sleep (0x46)
                Notify (\_SB.PCI0.SAT0.PRT2, One) // Device Check
            }
        }

        Method (EOFF, 0, NotSerialized)
        {
            BOFF ()
            Sleep (0x46)
            Notify (\_SB.PCI0.SAT0.PRT2, One) // Device Check
        }

        Method (BPCL, 0, NotSerialized)
        {
            Sleep (0x14)
            If (ODEF)
            {
                If (!CPBL)
                {
                    If (BY1C)
                    {
                        If (BYPR)
                        {
                            EOFF ()
                        }
                    }
                    ElseIf (!DPCS)
                    {
                        EON ()
                    }
                }

                BPOL = BY1C /* \BY1C */
            }
            ElseIf (BYPR)
            {
                BOFF ()
            }
        }

        Method (EPTS, 0, NotSerialized)
        {
            If (\_SB.PCI0.SAT0.PRT2._STA ())
            {
                BYIS = Zero
            }
            Else
            {
                BYIS = 0xFF
            }
        }

        Method (EWAK, 0, NotSerialized)
        {
            If (ODEF)
            {
                If ((BYIS == 0xFF))
                {
                    If ((BY1C == Zero))
                    {
                        If (DPCS)
                        {
                            BOFF ()
                        }
                        Else
                        {
                            BAYF = One
                            GPEC = One
                        }
                    }
                    Else
                    {
                        Noop
                    }
                }
                Else
                {
                    If (!\_SB.PCI0.SAT0.PRT2._STA ())
                    {
                        Notify (\_SB.PCI0.SAT0.PRT2, One) // Device Check
                    }
                    ElseIf ((\_SB.PCI0.SAT0.P2MF && (SSTA == 0x04)))
                    {
                        Name (BFMN, Buffer (0x28){})
                        BFMN = PIID /* \PIID */
                        Local0 = Zero
                        Local1 = Zero
                        While ((!Local0 && (Local1 < 0x28)))
                        {
                            If ((DerefOf (\_SB.PCI0.SAT0.P2MN [Local1]) == DerefOf (BFMN [Local1])))
                            {
                                Local1++
                            }
                            Else
                            {
                                Local0 = One
                            }
                        }

                        If (Local0)
                        {
                            BOFF ()
                            Notify (\_SB.PCI0.SAT0.PRT2, One) // Device Check
                        }
                    }

                    If (((BY1C == Zero) && !\_SB.PCI0.SAT0.PRT2._STA ()))
                    {
                        BAYF = One
                        GPEC = One
                    }
                }
            }
            ElseIf (BY1O)
            {
                If (BYPR)
                {
                    BOFF ()
                }
            }
        }
    }
}

