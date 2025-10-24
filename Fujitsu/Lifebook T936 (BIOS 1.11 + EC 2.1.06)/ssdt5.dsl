/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250404 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt5.dat
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000000DA (218)
 *     Revision         0x02
 *     Checksum         0x34
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "DockSsdt"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20130117 (538116375)
 */
DefinitionBlock ("", "SSDT", 2, "FUJ   ", "DockSsdt", 0x00000001)
{
    External (_SB_.PCI0.XHC_.RHUB.HS05, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.SS05, DeviceObj)
    External (RPDS, IntObj)

    Name (DC1S, Zero)
    Scope (_SB)
    {
        Device (REPL)
        {
            Name (_HID, EisaId ("PNP0C15") /* Docking Station */)  // _HID: Hardware ID
            Name (_BDN, One)  // _BDN: BIOS Dock Name
            Name (_UID, One)  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (RPDS)
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_DCK, 1, NotSerialized)  // _DCK: Dock Present
            {
                Return (One)
            }

            Method (_EJ0, 1, NotSerialized)  // _EJx: Eject Device, x=0-9
            {
                Local0 = Zero
                While ((RPDS && (Local0 < 0x012C)))
                {
                    Sleep (0x64)
                    Local0 += One
                }
            }
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.HS05)
    {
        Name (_EJD, "_SB.REPL")  // _EJD: Ejection Dependent Device
    }

    Scope (\_SB.PCI0.XHC.RHUB.SS05)
    {
        Name (_EJD, "_SB.REPL")  // _EJD: Ejection Dependent Device
    }
}

