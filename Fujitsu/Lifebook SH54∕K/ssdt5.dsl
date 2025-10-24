/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt5.dat
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000000E0 (224)
 *     Revision         0x02
 *     Checksum         0x4F
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "AutoDlnk"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20061109 (537268489)
 */
DefinitionBlock ("", "SSDT", 2, "FUJ   ", "AutoDlnk", 0x00000001)
{
    External (_SB_.PCI0.PCE7, UnknownObj)
    External (_SB_.PCI0.PCE7.HPSX, UnknownObj)
    External (_SB_.PCI0.PCE7.PDCX, IntObj)
    External (ECON, IntObj)
    External (RP8D, UnknownObj)

    Scope (\)
    {
        Method (AWAK, 0, NotSerialized)
        {
            Notify (\_SB.PCI0.PCE7, Zero) // Bus Check
        }
    }

    Scope (\_GPE)
    {
        Method (_L01, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If (((RP8D == Zero) && \_SB.PCI0.PCE7.HPSX))
            {
                Sleep (0x64)
                If (\_SB.PCI0.PCE7.PDCX)
                {
                    \_SB.PCI0.PCE7.PDCX = One
                    \_SB.PCI0.PCE7.HPSX = One
                    If (\ECON)
                    {
                        Notify (\_SB.PCI0.PCE7, Zero) // Bus Check
                    }
                }
                Else
                {
                    \_SB.PCI0.PCE7.HPSX = One
                }
            }
        }
    }
}

