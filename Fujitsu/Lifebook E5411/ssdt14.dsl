/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt14.dat, Thu Mar 14 20:46:52 2024
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000074E (1870)
 *     Revision         0x02
 *     Checksum         0xA9
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "Win8Ssdt"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160422 (538313762)
 */
DefinitionBlock ("", "SSDT", 2, "FUJ   ", "Win8Ssdt", 0x00000001)
{
    External (_SB_.PC00, DeviceObj)
    External (_SB_.PC00.GFX0, DeviceObj)
    External (_SB_.PC00.GFX0.AINT, MethodObj)    // 2 Arguments
    External (_SB_.PC00.GFX0.DD1F, DeviceObj)
    External (_SB_.PC00.LPCB, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS01, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS02, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS03, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS04, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS05, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS05.PRT1, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS06, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS07, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS08, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS09, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS10, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS01, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS02, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS03, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS04, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS05, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS06, DeviceObj)
    External (AHKF, FieldUnitObj)
    External (BLLM, FieldUnitObj)
    External (BLLT, FieldUnitObj)
    External (BPLD, UnknownObj)
    External (BSWF, FieldUnitObj)
    External (HCEF, FieldUnitObj)
    External (LBLL, FieldUnitObj)
    External (LCDL, FieldUnitObj)
    External (LLCD, FieldUnitObj)

    Scope (\_SB.PC00.GFX0.DD1F)
    {
        Name (BCLP, Package (0x0D)
        {
            0x64, 
            0x32, 
            Zero, 
            0x0A, 
            0x14, 
            0x1E, 
            0x28, 
            0x32, 
            0x3C, 
            0x46, 
            0x50, 
            0x5A, 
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
            Return (BCL2) /* \_SB_.PC00.GFX0.DD1F.BCL2 */
        }

        Method (_BCM, 1, NotSerialized)  // _BCM: Brightness Control Method
        {
            LCDL = Arg0
            Name (BBCT, Buffer (BLLM){})
            BBCT = BLLT /* External reference */
            AINT (One, LERP (BCLP, BBCT, Arg0))
        }

        Method (_BQC, 0, NotSerialized)  // _BQC: Brightness Query Current
        {
            Return (LCDL) /* External reference */
        }

        Method (BLNF, 0, NotSerialized)
        {
            If ((BSWF == One))
            {
                Notify (\_SB.PC00.GFX0.DD1F, 0x87) // Device-Specific
            }

            If ((BSWF == 0x02))
            {
                Notify (\_SB.PC00.GFX0.DD1F, 0x86) // Device-Specific
            }

            BSWF = Zero
            AHKF |= One
        }

        Method (LERP, 3, NotSerialized)
        {
            If ((Arg2 == Zero))
            {
                Arg2 += One
            }

            Local0 = Zero
            While ((Local0 < BLLM))
            {
                Local1 = DerefOf (Arg0 [(Local0 + 0x02)])
                Local2 = DerefOf (Arg0 [(Local0 + 0x03)])
                If (((Arg2 >= Local1) && (Arg2 <= Local2)))
                {
                    Local3 = (0xFF - GBUF (Arg1, Local0))
                    Local4 = (0xFF - GBUF (Arg1, (Local0 + One)))
                    Local5 = ((((Local4 - Local3) * (Arg2 - Local1
                        )) / (Local2 - Local1)) + Local3)
                    Return (Local5)
                }

                Local0++
            }

            Return (Zero)
        }

        Method (GBUF, 2, NotSerialized)
        {
            CreateByteField (Arg0, Arg1, BLL0)
            Return (BLL0) /* \_SB_.PC00.GFX0.DD1F.GBUF.BLL0 */
        }
    }

    Scope (\)
    {
        Method (MPLX, 4, Serialized)
        {
            CreateByteField (BPLD, 0x08, PLDV)
            CreateByteField (BPLD, 0x0C, PLDE)
            CreateWordField (BPLD, 0x0A, PLDG)
            CreateWordField (BPLD, 0x10, PLVO)
            CreateWordField (BPLD, 0x12, PLHO)
            PLDG = (Arg0 << 0x07)
            PLDV = Arg1
            PLVO = Arg2
            PLHO = Arg3
            If ((Arg1 & 0x03))
            {
                PLDE |= 0x03
            }
            Else
            {
                PLDE &= 0xFC
            }

            Return (BPLD) /* External reference */
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS01)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS02)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS03)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS04)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS05)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS05.PRT1)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS06)
    {
        Device (CM01)
        {
            Name (_ADR, 0x06)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (MPLX (0x06, 0x20, 0xC8, 0x96))
            }
        }

        If (HCEF)
        {
            Device (IC01)
            {
                Name (_ADR, 0x08)  // _ADR: Address
                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (MPLX (0x08, 0x20, 0xC8, 0x96))
                }
            }
        }
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS07)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS08)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS09)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.HS10)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.SS01)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.SS02)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.SS03)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.SS04)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.SS05)
    {
    }

    Scope (\_SB.PC00.XHCI.RHUB.SS06)
    {
    }
}

