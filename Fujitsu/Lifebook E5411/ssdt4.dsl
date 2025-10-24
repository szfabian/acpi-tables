/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of ssdt4.dat, Thu Mar 14 20:46:53 2024
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000046 (70)
 *     Revision         0x02
 *     Checksum         0x26
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "Gabi0001"
 *     OEM Revision     0x00000002 (2)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160422 (538313762)
 */
DefinitionBlock ("", "SSDT", 2, "FUJ   ", "Gabi0001", 0x00000002)
{
    External (FSMI, MethodObj)    // 4 Arguments

    Scope (\_SB)
    {
        Method (GBSM, 0, NotSerialized)
        {
            FSMI (0x96, Zero, Zero, Zero)
        }
    }
}

