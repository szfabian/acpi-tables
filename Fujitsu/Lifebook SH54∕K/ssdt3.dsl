/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt3.dat
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000A68 (2664)
 *     Revision         0x02
 *     Checksum         0x1B
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "Win8Ssdt"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20061109 (537268489)
 */
DefinitionBlock ("", "SSDT", 2, "FUJ   ", "Win8Ssdt", 0x00000001)
{
    External (_SB_.PCI0.EHC1, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT0, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT1, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT2, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT3, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT4, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT5, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT6, DeviceObj)
    External (_SB_.PCI0.EHC1.RHUB.PRT0.PRT7, DeviceObj)
    External (_SB_.PCI0.EHC2, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0.PRT0, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0.PRT1, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0.PRT2, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0.PRT3, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0.PRT4, DeviceObj)
    External (_SB_.PCI0.EHC2.RHUB.PRT0.PRT5, DeviceObj)
    External (_SB_.PCI0.GFX0.LCD_, DeviceObj)
    External (_SB_.PCI0.LPCB.FJEX.GBLS, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.FJEX.SBL3, MethodObj)    // 2 Arguments
    External (_SB_.PCI0.LPCB.FJEX.SBLL, MethodObj)    // 1 Arguments
    External (_SB_.PCI0.XHC_, DeviceObj)
    External (_SB_.PCI0.XHC_.PR2_, FieldUnitObj)
    External (_SB_.PCI0.XHC_.PR3_, FieldUnitObj)
    External (_SB_.PCI0.XHC_.RHUB.HSP1, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.HSP2, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.HSP3, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.HSP4, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.SSP1, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.SSP2, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.SSP3, DeviceObj)
    External (_SB_.PCI0.XHC_.RHUB.SSP4, DeviceObj)
    External (AHKF, FieldUnitObj)
    External (BSWF, FieldUnitObj)
    External (LCDL, FieldUnitObj)
    External (OSYS, FieldUnitObj)
    External (WCHO, FieldUnitObj)
    External (WCVO, FieldUnitObj)

    Scope (\_SB.PCI0.GFX0.LCD)
    {
        Name (BCLP, Package (0x0E)
        {
            0x64, 
            0x2E, 
            One, 
            0x0A, 
            0x13, 
            0x1C, 
            0x25, 
            0x2E, 
            0x37, 
            0x40, 
            0x49, 
            0x52, 
            0x5B, 
            0x64
        })
        Name (BCL2, Package (0x67)
        {
            0x64, 
            0x32, 
            Zero, 
            One, 
            0x02, 
            0x03, 
            0x04, 
            0x05, 
            0x06, 
            0x07, 
            0x08, 
            0x09, 
            0x0A, 
            0x0B, 
            0x0C, 
            0x0D, 
            0x0E, 
            0x0F, 
            0x10, 
            0x11, 
            0x12, 
            0x13, 
            0x14, 
            0x15, 
            0x16, 
            0x17, 
            0x18, 
            0x19, 
            0x1A, 
            0x1B, 
            0x1C, 
            0x1D, 
            0x1E, 
            0x1F, 
            0x20, 
            0x21, 
            0x22, 
            0x23, 
            0x24, 
            0x25, 
            0x26, 
            0x27, 
            0x28, 
            0x29, 
            0x2A, 
            0x2B, 
            0x2C, 
            0x2D, 
            0x2E, 
            0x2F, 
            0x30, 
            0x31, 
            0x32, 
            0x33, 
            0x34, 
            0x35, 
            0x36, 
            0x37, 
            0x38, 
            0x39, 
            0x3A, 
            0x3B, 
            0x3C, 
            0x3D, 
            0x3E, 
            0x3F, 
            0x40, 
            0x41, 
            0x42, 
            0x43, 
            0x44, 
            0x45, 
            0x46, 
            0x47, 
            0x48, 
            0x49, 
            0x4A, 
            0x4B, 
            0x4C, 
            0x4D, 
            0x4E, 
            0x4F, 
            0x50, 
            0x51, 
            0x52, 
            0x53, 
            0x54, 
            0x55, 
            0x56, 
            0x57, 
            0x58, 
            0x59, 
            0x5A, 
            0x5B, 
            0x5C, 
            0x5D, 
            0x5E, 
            0x5F, 
            0x60, 
            0x61, 
            0x62, 
            0x63, 
            0x64
        })
        Method (_BCL, 0, NotSerialized)  // _BCL: Brightness Control Levels
        {
            If ((OSYS >= 0x07DC))
            {
                Return (BCL2) /* \_SB_.PCI0.GFX0.LCD_.BCL2 */
            }
            Else
            {
                Return (BCLP) /* \_SB_.PCI0.GFX0.LCD_.BCLP */
            }
        }

        Method (_BCM, 1, NotSerialized)  // _BCM: Brightness Control Method
        {
            If ((OSYS >= 0x07DC))
            {
                LCDL = Arg0
                \_SB.PCI0.LPCB.FJEX.SBL3 (BCLP, Arg0)
            }
            ElseIf (((Arg0 >= One) && (Arg0 <= 0x64)))
            {
                \_SB.PCI0.LPCB.FJEX.SBLL (((Arg0 - One) / 0x09))
            }
        }

        Method (_BQC, 0, NotSerialized)  // _BQC: Brightness Query Current
        {
            If ((OSYS >= 0x07DC))
            {
                Return (LCDL) /* External reference */
            }
            Else
            {
                Local0 = (\_SB.PCI0.LPCB.FJEX.GBLS () & 0xFF)
                Return (DerefOf (BCLP [(Local0 + 0x02)]))
            }
        }

        Method (BLNF, 0, NotSerialized)
        {
            If ((BSWF == One))
            {
                Notify (\_SB.PCI0.GFX0.LCD, 0x87) // Device-Specific
            }

            If ((BSWF == 0x02))
            {
                Notify (\_SB.PCI0.GFX0.LCD, 0x86) // Device-Specific
            }

            BSWF = Zero
            AHKF |= One
        }
    }

    Scope (\_SB.PCI0.EHC1)
    {
        Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
        {
            0x0D, 
            0x03
        })
    }

    Scope (\_SB.PCI0.EHC2)
    {
        Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
        {
            0x0D, 
            0x03
        })
    }

    Scope (\_SB.PCI0.XHC)
    {
        Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
        {
            0x0D, 
            0x03
        })
    }

    Scope (\)
    {
        Name (UPNC, Package (0x04)
        {
            Zero, 
            0xFF, 
            Zero, 
            Zero
        })
        Name (UPCA, Package (0x04)
        {
            0xFF, 
            Zero, 
            Zero, 
            Zero
        })
        Name (UPCE, Package (0x04)
        {
            0xFF, 
            0x02, 
            Zero, 
            Zero
        })
        Name (UPCH, Package (0x04)
        {
            0xFF, 
            0xFF, 
            Zero, 
            Zero
        })
        Name (UPC3, Package (0x04)
        {
            0xFF, 
            0x03, 
            Zero, 
            Zero
        })
        Name (BPLD, Buffer (0x14)
        {
            /* 0000 */  0x82, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
            /* 0008 */  0x30, 0x9C, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // 0.......
            /* 0010 */  0xFF, 0xFF, 0xFF, 0xFF                           // ....
        })
        Method (MPLD, 2, Serialized)
        {
            CreateByteField (BPLD, 0x08, PLDV)
            CreateByteField (BPLD, 0x0C, PLDE)
            CreateWordField (BPLD, 0x0A, PLDG)
            PLDG = (Arg0 << 0x07)
            PLDV = (Arg1 | 0x30)
            If (Arg1)
            {
                PLDE |= 0x03
            }
            Else
            {
                PLDE &= 0xFC
            }

            Return (BPLD) /* \BPLD */
        }

        Method (GVOF, 1, NotSerialized)
        {
            Name (BVOF, Buffer (0x1C){})
            BVOF = WCVO /* External reference */
            CreateWordField (BVOF, (Arg0 * 0x02), VOFF)
            Return (VOFF) /* \GVOF.VOFF */
        }

        Method (GHOF, 1, NotSerialized)
        {
            Name (BHOF, Buffer (0x1C){})
            BHOF = WCHO /* External reference */
            CreateWordField (BHOF, (Arg0 * 0x02), HOFF)
            Return (HOFF) /* \GHOF.HOFF */
        }

        Method (MPLX, 4, Serialized)
        {
            CreateByteField (BPLD, 0x08, PLDV)
            CreateByteField (BPLD, 0x0C, PLDE)
            CreateWordField (BPLD, 0x0A, PLDG)
            CreateWordField (BPLD, 0x10, PLVO)
            CreateWordField (BPLD, 0x12, PLHO)
            PLDG = (Arg0 << 0x07)
            If ((OSYS >= 0x07DC))
            {
                PLDV = Arg1
                PLVO = Arg2
                PLHO = Arg3
            }
            Else
            {
                PLDV = ((Arg1 & 0xFFFFFFFFFFFFFFC7) | 0x30)
            }

            If ((Arg1 & 0x03))
            {
                PLDE |= 0x03
            }
            Else
            {
                PLDE &= 0xFC
            }

            Return (BPLD) /* \BPLD */
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (One, Zero))
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT0)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCA) /* \UPCA */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x03, One))
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT1)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCA) /* \UPCA */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x04, One))
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT2)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCA) /* \UPCA */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x05, One))
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT3)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x06, Zero))
        }

        Device (CAM3)
        {
            Name (_ADR, 0x04)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (MPLX (0x06, 0x20, GVOF (0x03), GHOF (0x03)))
            }
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT4)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x07, Zero))
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT5)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x08, Zero))
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT6)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPNC) /* \UPNC */
        }
    }

    Scope (\_SB.PCI0.EHC1.RHUB.PRT0.PRT7)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPNC) /* \UPNC */
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x02, Zero))
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0.PRT0)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPNC) /* \UPNC */
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0.PRT1)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCA) /* \UPCA */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x0C, One))
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0.PRT2)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x0D, Zero))
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0.PRT3)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPCH) /* \UPCH */
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (MPLD (0x0E, Zero))
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0.PRT4)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPNC) /* \UPNC */
        }
    }

    Scope (\_SB.PCI0.EHC2.RHUB.PRT0.PRT5)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (UPNC) /* \UPNC */
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.HSP1)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR2 & One))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPC3) /* \UPC3 */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR2 & One))
            {
                Return (MPLD (0x15, Zero))
            }

            Return (MPLD (0x15, One))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.HSP2)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR2 & 0x02))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPC3) /* \UPC3 */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR2 & 0x02))
            {
                Return (MPLD (0x16, Zero))
            }

            Return (MPLD (0x16, One))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.HSP3)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR2 & 0x04))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPC3) /* \UPC3 */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR2 & 0x04))
            {
                Return (MPLD (0x17, Zero))
            }

            Return (MPLD (0x17, One))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.HSP4)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR2 & 0x08))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPNC) /* \UPNC */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR2 & 0x08))
            {
                Return (MPLD (0x18, Zero))
            }

            Return (MPLD (0x18, Zero))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.SSP1)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR3 & One))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPC3) /* \UPC3 */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR3 & One))
            {
                Return (MPLD (0x15, Zero))
            }

            Return (MPLD (0x15, One))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.SSP2)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR3 & 0x02))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPC3) /* \UPC3 */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR3 & 0x02))
            {
                Return (MPLD (0x16, Zero))
            }

            Return (MPLD (0x16, One))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.SSP3)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR3 & 0x04))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPC3) /* \UPC3 */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR3 & 0x04))
            {
                Return (MPLD (0x17, Zero))
            }

            Return (MPLD (0x17, One))
        }
    }

    Scope (\_SB.PCI0.XHC.RHUB.SSP4)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            If (!(PR3 & 0x08))
            {
                Return (UPNC) /* \UPNC */
            }

            Return (UPNC) /* \UPNC */
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            If (!(PR3 & 0x08))
            {
                Return (MPLD (0x18, Zero))
            }

            Return (MPLD (0x18, Zero))
        }
    }
}

