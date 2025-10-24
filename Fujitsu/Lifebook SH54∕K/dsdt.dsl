/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20230628 (64-bit version)
 * Copyright (c) 2000 - 2023 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of dsdt.dat
 *
 * Original Table Header:
 *     Signature        "DSDT"
 *     Length           0x000097F3 (38899)
 *     Revision         0x02
 *     Checksum         0xF7
 *     OEM ID           "FUJ   "
 *     OEM Table ID     "FJNB24F "
 *     OEM Revision     0x01080000 (17301504)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20061109 (537268489)
 */
DefinitionBlock ("", "DSDT", 2, "FUJ   ", "FJNB24F ", 0x01080000)
{
    /*
     * iASL Warning: There were 7 external control methods found during
     * disassembly, but only 0 were resolved (7 unresolved). Additional
     * ACPI tables may be required to properly disassemble the code. This
     * resulting disassembler output file may not compile because the
     * disassembler did not know how many arguments to assign to the
     * unresolved methods. Note: SSDTs can be dynamically loaded at
     * runtime and may or may not be available via the host OS.
     *
     * To specify the tables needed to resolve external control method
     * references, the -e option can be used to specify the filenames.
     * Example iASL invocations:
     *     iasl -e ssdt1.aml ssdt2.aml ssdt3.aml -d dsdt.aml
     *     iasl -e dsdt.aml ssdt2.aml -d ssdt1.aml
     *     iasl -e ssdt*.aml -d dsdt.aml
     *
     * In addition, the -fe option can be used to specify a file containing
     * control method external declarations with the associated method
     * argument counts. Each line of the file must be of the form:
     *     External (<method pathname>, MethodObj, <argument count>)
     * Invocation:
     *     iasl -fe refs.txt -d dsdt.aml
     *
     * The following methods were unresolved and many not compile properly
     * because the disassembler had to guess at the number of arguments
     * required for each:
     */
    External (_PR_.CPU0._PPC, UnknownObj)
    External (_SB_.PCI0.GFX0.LCD_.BLNF, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.SAT0.BPCL, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.SAT0.EOFF, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.SAT0.EON_, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.SAT0.EPTS, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (_SB_.PCI0.SAT0.EWAK, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (AWAK, MethodObj)    // Warning: Unknown method, guessing 0 arguments
    External (PDC0, UnknownObj)
    External (PDC1, UnknownObj)
    External (PDC2, UnknownObj)
    External (PDC3, UnknownObj)
    External (PDC4, UnknownObj)
    External (PDC5, UnknownObj)
    External (PDC6, UnknownObj)
    External (PDC7, UnknownObj)
    External (PSTM, IntObj)

    OperationRegion (GNVS, SystemMemory, 0xDAF9EC18, 0x01C8)
    Field (GNVS, AnyAcc, Lock, Preserve)
    {
        OSYS,   16, 
        SMIF,   8, 
        PRM0,   8, 
        PRM1,   8, 
        SCIF,   8, 
        PRM2,   8, 
        PRM3,   8, 
        LCKF,   8, 
        PRM4,   8, 
        PRM5,   8, 
        P80D,   32, 
        LIDS,   8, 
        PWRS,   8, 
        DBGS,   8, 
        THOF,   8, 
        ACT1,   8, 
        ACTT,   8, 
        PSVT,   8, 
        TC1V,   8, 
        TC2V,   8, 
        TSPV,   8, 
        CRTT,   8, 
        DTSE,   8, 
        DTS1,   8, 
        DTS2,   8, 
        DTSF,   8, 
        Offset (0x25), 
        REVN,   8, 
        IFFS,   8, 
        Offset (0x28), 
        APIC,   8, 
        TCNT,   8, 
        PCP0,   8, 
        PCP1,   8, 
        PPCM,   8, 
        PPMF,   32, 
        C67L,   8, 
        NATP,   8, 
        CMAP,   8, 
        CMBP,   8, 
        LPTP,   8, 
        FDCP,   8, 
        CMCP,   8, 
        CIRP,   8, 
        SMSC,   8, 
        W381,   8, 
        SMC1,   8, 
        IGDS,   8, 
        TLST,   8, 
        CADL,   8, 
        PADL,   8, 
        CSTE,   16, 
        NSTE,   16, 
        SSTE,   16, 
        NDID,   8, 
        DID1,   32, 
        DID2,   32, 
        DID3,   32, 
        DID4,   32, 
        DID5,   32, 
        KSV0,   32, 
        KSV1,   8, 
        Offset (0x67), 
        BLCS,   8, 
        BRTL,   8, 
        ALSE,   8, 
        ALAF,   8, 
        LLOW,   8, 
        LHIH,   8, 
        Offset (0x6E), 
        EMAE,   8, 
        EMAP,   16, 
        EMAL,   16, 
        Offset (0x74), 
        MEFE,   8, 
        DSTS,   8, 
        Offset (0x78), 
        TPMP,   8, 
        TPME,   8, 
        MORD,   8, 
        TCGP,   8, 
        PPRP,   32, 
        PPRQ,   8, 
        LPPR,   8, 
        GTF0,   56, 
        GTF2,   56, 
        IDEM,   8, 
        GTF1,   56, 
        BID,    8, 
        PLID,   8, 
        AOAC,   8, 
        SLDR,   32, 
        WAKR,   8, 
        Offset (0xAA), 
        ASLB,   32, 
        IBTT,   8, 
        IPAT,   8, 
        ITVF,   8, 
        ITVM,   8, 
        IPSC,   8, 
        IBLC,   8, 
        IBIA,   8, 
        ISSC,   8, 
        I409,   8, 
        I509,   8, 
        I609,   8, 
        I709,   8, 
        IPCF,   8, 
        IDMS,   8, 
        IF1E,   8, 
        HVCO,   8, 
        NXD1,   32, 
        NXD2,   32, 
        NXD3,   32, 
        NXD4,   32, 
        NXD5,   32, 
        NXD6,   32, 
        NXD7,   32, 
        NXD8,   32, 
        GSMI,   8, 
        PAVP,   8, 
        Offset (0xE1), 
        OSCC,   8, 
        NEXP,   8, 
        SBV1,   8, 
        SBV2,   8, 
        Offset (0xEB), 
        DSEN,   8, 
        ECON,   8, 
        GPIC,   8, 
        CTYP,   8, 
        L01C,   8, 
        VFN0,   8, 
        VFN1,   8, 
        VFN2,   8, 
        VFN3,   8, 
        VFN4,   8, 
        Offset (0x100), 
        NVGA,   32, 
        NVHA,   32, 
        AMDA,   32, 
        DID6,   32, 
        DID7,   32, 
        DID8,   32, 
        EBAS,   32, 
        CPSP,   32, 
        EECP,   32, 
        EVCP,   32, 
        XBAS,   32, 
        OBS1,   32, 
        OBS2,   32, 
        OBS3,   32, 
        OBS4,   32, 
        OBS5,   32, 
        OBS6,   32, 
        OBS7,   32, 
        OBS8,   32, 
        Offset (0x157), 
        ATMC,   8, 
        PTMC,   8, 
        ATRA,   8, 
        PTRA,   8, 
        PNHM,   32, 
        TBAB,   32, 
        TBAH,   32, 
        RTIP,   8, 
        TSOD,   8, 
        ATPC,   8, 
        PTPC,   8, 
        PFLV,   8, 
        BREV,   8, 
        SGMD,   8, 
        SGFL,   8, 
        PWOK,   8, 
        HLRS,   8, 
        DSEL,   8, 
        ESEL,   8, 
        PSEL,   8, 
        PWEN,   8, 
        PRST,   8, 
        MXD1,   32, 
        MXD2,   32, 
        MXD3,   32, 
        MXD4,   32, 
        MXD5,   32, 
        MXD6,   32, 
        MXD7,   32, 
        MXD8,   32, 
        GBAS,   16, 
        SGGP,   8, 
        Offset (0x19D), 
        ALFP,   8, 
        IMON,   8, 
        PDTS,   8, 
        PKGA,   8, 
        PAMT,   8, 
        AC0F,   8, 
        AC1F,   8, 
        DTS3,   8, 
        DTS4,   8, 
        Offset (0x1B2), 
        XHCI,   8, 
        XHPM,   8, 
        Offset (0x1B7), 
        XTUB,   32, 
        XTUS,   32, 
        XMPB,   32, 
        Offset (0x1C4), 
        LPMV,   8, 
        Offset (0x1C6), 
        DDRF,   8, 
        MM64,   8
    }

    OperationRegion (ONVS, SystemMemory, 0xDAF9EE18, 0x016B)
    Field (ONVS, AnyAcc, Lock, Preserve)
    {
        SWSV,   8, 
        BCMD,   8, 
        DID,    32, 
        QAG1,   32, 
        QAG2,   32, 
        QAG3,   32, 
        IRBF,   8, 
        IRBC,   16, 
        DCKF,   8, 
        NGTF,   8, 
        ADOS,   8, 
        CLCD,   8, 
        ALCD,   8, 
        CCRT,   8, 
        ACRT,   8, 
        CDPD,   8, 
        ADPD,   8, 
        CDVI,   8, 
        ADVI,   8, 
        CHDM,   8, 
        AHDM,   8, 
        CDP,    8, 
        ADP,    8, 
        DSWF,   8, 
        BSWF,   8, 
        LSWF,   8, 
        AHKF,   8, 
        BLLM,   8, 
        BLLT,   96, 
        BLT2,   96, 
        LCDL,   8, 
        SPAF,   8, 
        SPBF,   8, 
        PPF,    8, 
        FDCF,   8, 
        SIDF,   8, 
        IMTF,   8, 
        Offset (0x49), 
        KPRE,   8, 
        PPRE,   8, 
        NSLD,   8, 
        BLEN,   8, 
        WLEN,   8, 
        UWEN,   8, 
        UMEN,   8, 
        MC0D,   8, 
        MC1D,   8, 
        MC2D,   8, 
        CESF,   8, 
        HWPC,   8, 
        CC6F,   8, 
        FC6F,   8, 
        BAYF,   8, 
        WAKT,   8, 
        AHCE,   8, 
        BTNT,   8, 
        TPMF,   8, 
        CPBL,   8, 
        FTSM,   8, 
        RPCP,   8, 
        GSNR,   8, 
        BBSP,   8, 
        HWPM,   8, 
        TBPC,   8, 
        AS34,   8, 
        BIFL,   8, 
        DCLW,   8, 
        CUOV,   8, 
        CDOV,   8, 
        TCOV,   8, 
        FCCT,   8, 
        FDLT,   8, 
        TJ85,   8, 
        FCC2,   8, 
        LEDF,   8, 
        LEDE,   8, 
        FDS0,   8, 
        FDS1,   8, 
        ACCX,   8, 
        BTCX,   8, 
        ECOF,   8, 
        RPPC,   8, 
        ODEF,   8, 
        AMBE,   8, 
        ACPE,   8, 
        FLBF,   8, 
        SIS0,   8, 
        SIS1,   8, 
        SIS2,   8, 
        SIS3,   8, 
        SIS4,   8, 
        SIS5,   8, 
        SIS6,   8, 
        SIS7,   8, 
        SIS8,   8, 
        SIS9,   8, 
        SISA,   8, 
        SISB,   8, 
        SISC,   8, 
        SISD,   8, 
        SISE,   8, 
        SISF,   8, 
        SISG,   8, 
        SISH,   8, 
        SISI,   8, 
        SISJ,   8, 
        SISK,   8, 
        DIDS,   32, 
        CDDM,   8, 
        ADDM,   8, 
        CDDD,   8, 
        ADDD,   8, 
        AUCS,   8, 
        SP1W,   8, 
        EDID,   1024, 
        RAKP,   8, 
        POSS,   8, 
        POSC,   8, 
        N2FN,   8, 
        CSEN,   8, 
        NRMC,   8, 
        ZPOD,   8, 
        U2CF,   8, 
        PWBP,   8, 
        IONE,   8, 
        RFHF,   8, 
        KBBL,   8, 
        WCVO,   224, 
        WCHO,   224, 
        WLWK,   8, 
        IMTS,   8, 
        LCDA,   8, 
        WMRM,   8, 
        TP2H,   8, 
        WMAE,   8, 
        FNCE,   8, 
        CDP2,   16, 
        ADP2,   16, 
        CDD2,   16, 
        ADD2,   16
    }

    OperationRegion (ORSV, SystemMemory, 0xDAEEEF98, 0x0046)
    Field (ORSV, AnyAcc, Lock, Preserve)
    {
        WAPB,   8, 
        SBWB,   8, 
        WAPS,   32, 
        WAPD,   16, 
        OWET,   8, 
        OYAB,   8, 
        PIID,   320, 
        BTSC,   8, 
        BTIR,   32, 
        BTI2,   32, 
        BTCF,   8, 
        SBWF,   8, 
        OUKF,   8, 
        IOER,   8, 
        F3HK,   8, 
        HYBT,   8, 
        IANF,   8, 
        CANF,   8, 
        LWBW,   8, 
        USAF,   8, 
        KBCF,   8
    }

    Name (SP2O, 0x4E)
    Name (SP1O, 0x164E)
    Name (IO1B, 0x0600)
    Name (IO1L, 0x70)
    Name (IO2B, 0x0680)
    Name (IO2L, 0x20)
    Name (IO3B, 0x0290)
    Name (IO3L, 0x10)
    Name (SP3O, 0x2E)
    Name (IO4B, 0x0A20)
    Name (IO4L, 0x20)
    Name (MCHB, 0xFED10000)
    Name (MCHL, 0x8000)
    Name (EGPB, 0xFED19000)
    Name (EGPL, 0x1000)
    Name (DMIB, 0xFED18000)
    Name (DMIL, 0x1000)
    Name (IFPB, 0xFED14000)
    Name (IFPL, 0x1000)
    Name (PEBS, 0xF8000000)
    Name (PELN, 0x04000000)
    Name (SMBS, 0x0580)
    Name (SMBL, 0x20)
    Name (PBLK, 0x0410)
    Name (PMBS, 0x0400)
    Name (PMLN, 0x80)
    Name (LVL2, 0x0414)
    Name (LVL3, 0x0415)
    Name (LVL4, 0x0416)
    Name (SMIP, 0xB2)
    Name (GPBS, 0x0500)
    Name (GPLN, 0x80)
    Name (APCB, 0xFEC00000)
    Name (APCL, 0x1000)
    Name (PM30, 0x0430)
    Name (SRCB, 0xFED1C000)
    Name (SRCL, 0x4000)
    Name (HPTB, 0xFED00000)
    Name (HPTC, 0xFED1F404)
    Name (ACPH, 0xDE)
    Name (ASSB, Zero)
    Name (AOTB, Zero)
    Name (AAXB, Zero)
    Name (PEHP, One)
    Name (SHPC, One)
    Name (PEPM, One)
    Name (PEER, One)
    Name (PECS, One)
    Name (DSSP, Zero)
    Name (FHPP, Zero)
    Name (FMBL, One)
    Name (FDTP, 0x02)
    Name (FUPS, 0x03)
    Name (BSH, Zero)
    Name (BEL, One)
    Name (BEH, 0x02)
    Name (BRH, 0x03)
    Name (BTF, 0x04)
    Name (BHC, 0x05)
    Name (BYB, 0x06)
    Name (BWB, 0x06)
    Name (BPH, 0x07)
    Name (BSHS, 0x08)
    Name (BELC, 0x09)
    Name (BRHP, 0x0A)
    Name (BTFC, 0x0B)
    Name (BEHP, 0x0C)
    Name (BELP, 0x0E)
    Name (BTL, 0x10)
    Name (BTFP, 0x11)
    Name (BSR, 0x14)
    Name (BCC, 0x1C)
    Name (BOF, 0x20)
    Name (BEF, 0x21)
    Name (BLLE, 0x22)
    Name (BLLC, 0x23)
    Name (BLCA, 0x24)
    Name (BLLS, 0x25)
    Name (BLLP, 0x26)
    Name (BLLD, 0x27)
    Name (BKF, 0x28)
    Name (BHBE, 0x30)
    Name (BHBC, 0x31)
    Name (BHBN, 0x32)
    Name (BHBM, 0x33)
    Name (TCGM, One)
    Name (TRTP, One)
    Name (WDTE, One)
    Name (TRTD, 0x02)
    Name (TRTI, 0x03)
    Name (GCDD, One)
    Name (DSTA, 0x0A)
    Name (DSLO, 0x0C)
    Name (DSLC, 0x0E)
    Name (PITS, 0x10)
    Name (SBCS, 0x12)
    Name (SALS, 0x13)
    Name (LSSS, 0x2A)
    Name (SOOT, 0x35)
    Name (PDBR, 0x4D)
    Name (DPPB, 0xFED98000)
    Name (DPPL, 0x8000)
    Name (RPEN, Zero)
    Name (RPDS, Zero)
    Name (SSTA, Zero)
    Name (VSTH, Zero)
    Name (WN8H, Zero)
    Name (NGTI, 0x06)
    Name (GINT, Zero)
    Name (ECCI, 0x76)
    Name (PLWM, Zero)
    Name (PTAL, Zero)
    Name (LCDS, Zero)
    Name (LLV2, Zero)
    Name (SKPF, Zero)
    OperationRegion (VIST, SystemMemory, 0xDAE97018, 0x0948)
    OperationRegion (WIN8, SystemMemory, 0xDAE98018, 0x0A68)
    Scope (_SB)
    {
        Method (_INI, 0, NotSerialized)  // _INI: Initialize
        {
            OSYS = 0x07D0
            If (CondRefOf (_OSI, Local0))
            {
                If (_OSI ("Linux"))
                {
                    OSYS = 0x03E8
                }

                If (_OSI ("Windows 2001"))
                {
                    OSYS = 0x07D1
                }

                If (_OSI ("Windows 2001 SP1"))
                {
                    OSYS = 0x07D1
                }

                If (_OSI ("Windows 2001 SP2"))
                {
                    OSYS = 0x07D2
                }

                If (_OSI ("Windows 2006"))
                {
                    OSYS = 0x07D6
                }

                If (_OSI ("Windows 2009"))
                {
                    OSYS = 0x07D9
                }

                If (_OSI ("Windows 2012"))
                {
                    OSYS = 0x07DC
                }
            }

            If ((OSYS >= 0x07DC))
            {
                Load (WIN8, WN8H) /* \WN8H */
            }
            ElseIf ((OSYS >= 0x07D6))
            {
                Load (VIST, VSTH) /* \VSTH */
            }
        }
    }

    Scope (_PR)
    {
        Processor (CPU0, 0x01, 0x00000410, 0x06){}
        Processor (CPU1, 0x02, 0x00000410, 0x06){}
        Processor (CPU2, 0x03, 0x00000410, 0x06){}
        Processor (CPU3, 0x04, 0x00000410, 0x06){}
        Processor (CPU4, 0x05, 0x00000410, 0x06){}
        Processor (CPU5, 0x06, 0x00000410, 0x06){}
        Processor (CPU6, 0x07, 0x00000410, 0x06){}
        Processor (CPU7, 0x08, 0x00000410, 0x06){}
    }

    Scope (_SB)
    {
        Name (PR00, Package (0x1C)
        {
            Package (0x04)
            {
                0x001FFFFF, 
                One, 
                LNKE, 
                Zero
            }, 

            Package (0x04)
            {
                0x001FFFFF, 
                0x02, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0x0014FFFF, 
                Zero, 
                LNKG, 
                Zero
            }, 

            Package (0x04)
            {
                0x001DFFFF, 
                Zero, 
                LNKG, 
                Zero
            }, 

            Package (0x04)
            {
                0x001AFFFF, 
                Zero, 
                LNKH, 
                Zero
            }, 

            Package (0x04)
            {
                0x001BFFFF, 
                Zero, 
                LNKF, 
                Zero
            }, 

            Package (0x04)
            {
                0x0018FFFF, 
                Zero, 
                LNKE, 
                Zero
            }, 

            Package (0x04)
            {
                0x0019FFFF, 
                Zero, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0x0016FFFF, 
                Zero, 
                LNKG, 
                Zero
            }, 

            Package (0x04)
            {
                0x0016FFFF, 
                One, 
                LNKH, 
                Zero
            }, 

            Package (0x04)
            {
                0x0016FFFF, 
                0x02, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                One, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                0x02, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                0x03, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                One, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                0x02, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                0x03, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                Zero, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                One, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                0x02, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                0x03, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0x0002FFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                One, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                0x02, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                0x03, 
                LNKD, 
                Zero
            }
        })
        Name (AR00, Package (0x1C)
        {
            Package (0x04)
            {
                0x001FFFFF, 
                One, 
                Zero, 
                0x14
            }, 

            Package (0x04)
            {
                0x001FFFFF, 
                0x02, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0x0014FFFF, 
                Zero, 
                Zero, 
                0x16
            }, 

            Package (0x04)
            {
                0x001DFFFF, 
                Zero, 
                Zero, 
                0x16
            }, 

            Package (0x04)
            {
                0x001AFFFF, 
                Zero, 
                Zero, 
                0x17
            }, 

            Package (0x04)
            {
                0x001BFFFF, 
                Zero, 
                Zero, 
                0x15
            }, 

            Package (0x04)
            {
                0x0018FFFF, 
                Zero, 
                Zero, 
                0x14
            }, 

            Package (0x04)
            {
                0x0019FFFF, 
                Zero, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0x0016FFFF, 
                Zero, 
                Zero, 
                0x16
            }, 

            Package (0x04)
            {
                0x0016FFFF, 
                One, 
                Zero, 
                0x17
            }, 

            Package (0x04)
            {
                0x0016FFFF, 
                0x02, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                One, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                0x02, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0x001CFFFF, 
                0x03, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                One, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                0x02, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0x0001FFFF, 
                0x03, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                Zero, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                One, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                0x02, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0x0006FFFF, 
                0x03, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0x0002FFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                One, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                0x02, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0x0004FFFF, 
                0x03, 
                Zero, 
                0x13
            }
        })
        Name (PR04, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKD, 
                Zero
            }
        })
        Name (AR04, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x13
            }
        })
        Name (PR05, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKA, 
                Zero
            }
        })
        Name (AR05, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x10
            }
        })
        Name (PR06, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKB, 
                Zero
            }
        })
        Name (AR06, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x11
            }
        })
        Name (PR07, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKC, 
                Zero
            }
        })
        Name (AR07, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x12
            }
        })
        Name (PR08, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKD, 
                Zero
            }
        })
        Name (AR08, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x13
            }
        })
        Name (PR09, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKA, 
                Zero
            }
        })
        Name (AR09, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x10
            }
        })
        Name (PR0E, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKB, 
                Zero
            }
        })
        Name (AR0E, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x11
            }
        })
        Name (PR0F, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKC, 
                Zero
            }
        })
        Name (AR0F, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x12
            }
        })
        Name (PR02, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKD, 
                Zero
            }
        })
        Name (AR02, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x13
            }
        })
        Name (PR0A, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKA, 
                Zero
            }
        })
        Name (AR0A, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x10
            }
        })
        Name (PR0B, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKC, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKB, 
                Zero
            }
        })
        Name (AR0B, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x12
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x11
            }
        })
        Name (PR0C, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                LNKD, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                LNKA, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                LNKB, 
                Zero
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                LNKC, 
                Zero
            }
        })
        Name (AR0C, Package (0x04)
        {
            Package (0x04)
            {
                0xFFFF, 
                Zero, 
                Zero, 
                0x13
            }, 

            Package (0x04)
            {
                0xFFFF, 
                One, 
                Zero, 
                0x10
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x02, 
                Zero, 
                0x11
            }, 

            Package (0x04)
            {
                0xFFFF, 
                0x03, 
                Zero, 
                0x12
            }
        })
    }

    Scope (_SB)
    {
        Device (PCI0)
        {
            Name (_HID, EisaId ("PNP0A08") /* PCI Express Bus */)  // _HID: Hardware ID
            Name (_CID, EisaId ("PNP0A03") /* PCI Bus */)  // _CID: Compatible ID
            Name (_ADR, Zero)  // _ADR: Address
            Method (^BN00, 0, NotSerialized)
            {
                Return (Zero)
            }

            Method (_BBN, 0, NotSerialized)  // _BBN: BIOS Bus Number
            {
                Return (BN00 ())
            }

            Name (_UID, Zero)  // _UID: Unique ID
            Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
            {
                If (PICM)
                {
                    Return (AR00 ())
                }

                Return (PR00 ())
            }

            OperationRegion (HBUS, PCI_Config, Zero, 0x0100)
            Field (HBUS, DWordAcc, NoLock, Preserve)
            {
                Offset (0x40), 
                EPEN,   1, 
                    ,   11, 
                EPBR,   20, 
                Offset (0x48), 
                MHEN,   1, 
                    ,   14, 
                MHBR,   17, 
                Offset (0x50), 
                GCLK,   1, 
                Offset (0x54), 
                D0EN,   1, 
                Offset (0x60), 
                PXEN,   1, 
                PXSZ,   2, 
                    ,   23, 
                PXBR,   6, 
                Offset (0x68), 
                DIEN,   1, 
                    ,   11, 
                DIBR,   20, 
                Offset (0x70), 
                    ,   20, 
                MEBR,   12, 
                Offset (0x80), 
                    ,   4, 
                PM0H,   2, 
                Offset (0x81), 
                PM1L,   2, 
                    ,   2, 
                PM1H,   2, 
                Offset (0x82), 
                PM2L,   2, 
                    ,   2, 
                PM2H,   2, 
                Offset (0x83), 
                PM3L,   2, 
                    ,   2, 
                PM3H,   2, 
                Offset (0x84), 
                PM4L,   2, 
                    ,   2, 
                PM4H,   2, 
                Offset (0x85), 
                PM5L,   2, 
                    ,   2, 
                PM5H,   2, 
                Offset (0x86), 
                PM6L,   2, 
                    ,   2, 
                PM6H,   2, 
                Offset (0x87), 
                Offset (0xA8), 
                    ,   20, 
                TUUD,   19, 
                Offset (0xBC), 
                    ,   20, 
                TLUD,   12, 
                Offset (0xC8), 
                    ,   7, 
                HTSE,   1
            }

            OperationRegion (MCHT, SystemMemory, 0xFED10000, 0x1100)
            Field (MCHT, ByteAcc, NoLock, Preserve)
            {
            }

            Name (BUF0, ResourceTemplate ()
            {
                WordBusNumber (ResourceProducer, MinFixed, MaxFixed, PosDecode,
                    0x0000,             // Granularity
                    0x0000,             // Range Minimum
                    0x00FF,             // Range Maximum
                    0x0000,             // Translation Offset
                    0x0100,             // Length
                    ,, _Y00)
                DWordIO (ResourceProducer, MinFixed, MaxFixed, PosDecode, EntireRange,
                    0x00000000,         // Granularity
                    0x00000000,         // Range Minimum
                    0x00000CF7,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00000CF8,         // Length
                    ,, , TypeStatic, DenseTranslation)
                IO (Decode16,
                    0x0CF8,             // Range Minimum
                    0x0CF8,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    )
                DWordIO (ResourceProducer, MinFixed, MaxFixed, PosDecode, EntireRange,
                    0x00000000,         // Granularity
                    0x00000D00,         // Range Minimum
                    0x0000FFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x0000F300,         // Length
                    ,, , TypeStatic, DenseTranslation)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000A0000,         // Range Minimum
                    0x000BFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00020000,         // Length
                    ,, , AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000C0000,         // Range Minimum
                    0x000C3FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y01, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000C4000,         // Range Minimum
                    0x000C7FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y02, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000C8000,         // Range Minimum
                    0x000CBFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y03, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000CC000,         // Range Minimum
                    0x000CFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y04, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000D0000,         // Range Minimum
                    0x000D3FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y05, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000D4000,         // Range Minimum
                    0x000D7FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y06, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000D8000,         // Range Minimum
                    0x000DBFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y07, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000DC000,         // Range Minimum
                    0x000DFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y08, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000E0000,         // Range Minimum
                    0x000E3FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y09, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000E4000,         // Range Minimum
                    0x000E7FFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y0A, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000E8000,         // Range Minimum
                    0x000EBFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y0B, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000EC000,         // Range Minimum
                    0x000EFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00004000,         // Length
                    ,, _Y0C, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x000F0000,         // Range Minimum
                    0x000FFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0x00010000,         // Length
                    ,, _Y0D, AddressRangeMemory, TypeStatic)
                DWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x00000000,         // Granularity
                    0x00000000,         // Range Minimum
                    0xFEAFFFFF,         // Range Maximum
                    0x00000000,         // Translation Offset
                    0xFEB00000,         // Length
                    ,, _Y0E, AddressRangeMemory, TypeStatic)
                QWordMemory (ResourceProducer, PosDecode, MinFixed, MaxFixed, Cacheable, ReadWrite,
                    0x0000000000000000, // Granularity
                    0x0000000000010000, // Range Minimum
                    0x000000000001FFFF, // Range Maximum
                    0x0000000000000000, // Translation Offset
                    0x0000000000010000, // Length
                    ,, _Y0F, AddressRangeMemory, TypeStatic)
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (BUF0, \_SB.PCI0._Y00._MAX, PBMX)  // _MAX: Maximum Base Address
                PBMX = ((PELN >> 0x14) - 0x02)
                CreateWordField (BUF0, \_SB.PCI0._Y00._LEN, PBLN)  // _LEN: Length
                PBLN = ((PELN >> 0x14) - One)
                If (PM1L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y01._LEN, C0LN)  // _LEN: Length
                    C0LN = Zero
                }

                If ((PM1L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y01._RW, C0RW)  // _RW_: Read-Write Status
                    C0RW = Zero
                }

                If (PM1H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y02._LEN, C4LN)  // _LEN: Length
                    C4LN = Zero
                }

                If ((PM1H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y02._RW, C4RW)  // _RW_: Read-Write Status
                    C4RW = Zero
                }

                If (PM2L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y03._LEN, C8LN)  // _LEN: Length
                    C8LN = Zero
                }

                If ((PM2L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y03._RW, C8RW)  // _RW_: Read-Write Status
                    C8RW = Zero
                }

                If (PM2H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y04._LEN, CCLN)  // _LEN: Length
                    CCLN = Zero
                }

                If ((PM2H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y04._RW, CCRW)  // _RW_: Read-Write Status
                    CCRW = Zero
                }

                If (PM3L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y05._LEN, D0LN)  // _LEN: Length
                    D0LN = Zero
                }

                If ((PM3L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y05._RW, D0RW)  // _RW_: Read-Write Status
                    D0RW = Zero
                }

                If (PM3H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y06._LEN, D4LN)  // _LEN: Length
                    D4LN = Zero
                }

                If ((PM3H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y06._RW, D4RW)  // _RW_: Read-Write Status
                    D4RW = Zero
                }

                If (PM4L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y07._LEN, D8LN)  // _LEN: Length
                    D8LN = Zero
                }

                If ((PM4L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y07._RW, D8RW)  // _RW_: Read-Write Status
                    D8RW = Zero
                }

                If (PM4H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y08._LEN, DCLN)  // _LEN: Length
                    DCLN = Zero
                }

                If ((PM4H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y08._RW, DCRW)  // _RW_: Read-Write Status
                    DCRW = Zero
                }

                If (PM5L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y09._LEN, E0LN)  // _LEN: Length
                    E0LN = Zero
                }

                If ((PM5L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y09._RW, E0RW)  // _RW_: Read-Write Status
                    E0RW = Zero
                }

                If (PM5H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0A._LEN, E4LN)  // _LEN: Length
                    E4LN = Zero
                }

                If ((PM5H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0A._RW, E4RW)  // _RW_: Read-Write Status
                    E4RW = Zero
                }

                If (PM6L)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0B._LEN, E8LN)  // _LEN: Length
                    E8LN = Zero
                }

                If ((PM6L == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0B._RW, E8RW)  // _RW_: Read-Write Status
                    E8RW = Zero
                }

                If (PM6H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0C._LEN, ECLN)  // _LEN: Length
                    ECLN = Zero
                }

                If ((PM6H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0C._RW, ECRW)  // _RW_: Read-Write Status
                    ECRW = Zero
                }

                If (PM0H)
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0D._LEN, F0LN)  // _LEN: Length
                    F0LN = Zero
                }

                If ((PM0H == One))
                {
                    CreateBitField (BUF0, \_SB.PCI0._Y0D._RW, F0RW)  // _RW_: Read-Write Status
                    F0RW = Zero
                }

                CreateDWordField (BUF0, \_SB.PCI0._Y0E._MIN, M1MN)  // _MIN: Minimum Base Address
                CreateDWordField (BUF0, \_SB.PCI0._Y0E._MAX, M1MX)  // _MAX: Maximum Base Address
                CreateDWordField (BUF0, \_SB.PCI0._Y0E._LEN, M1LN)  // _LEN: Length
                M1MN = (TLUD << 0x14)
                M1LN = ((M1MX - M1MN) + One)
                If (((MM64 == Zero) || (OSYS <= 0x07D3)))
                {
                    CreateDWordField (BUF0, \_SB.PCI0._Y0F._LEN, MSLN)  // _LEN: Length
                    MSLN = Zero
                }
                Else
                {
                    CreateQWordField (BUF0, \_SB.PCI0._Y0F._LEN, M2LN)  // _LEN: Length
                    CreateQWordField (BUF0, \_SB.PCI0._Y0F._MIN, M2MN)  // _MIN: Minimum Base Address
                    CreateQWordField (BUF0, \_SB.PCI0._Y0F._MAX, M2MX)  // _MAX: Maximum Base Address
                    M2LN = 0x0000000400000000
                    If ((TUUD >= 0x1000))
                    {
                        M2MN = (TUUD << 0x14)
                    }
                    Else
                    {
                        M2MN = 0x0000000100000000
                    }

                    M2MX = ((M2MN + M2LN) - One)
                }

                Return (BUF0) /* \_SB_.PCI0.BUF0 */
            }

            Name (GUID, ToUUID ("33db4d5b-1ff7-401c-9657-7441c03dd766") /* PCI Host Bridge Device */)
            Name (SUPP, Zero)
            Name (CTRL, Zero)
            Name (XCNT, Zero)
            Method (_OSC, 4, Serialized)  // _OSC: Operating System Capabilities
            {
                Local0 = Arg3
                CreateDWordField (Local0, Zero, CDW1)
                CreateDWordField (Local0, 0x04, CDW2)
                CreateDWordField (Local0, 0x08, CDW3)
                If (^XHC.CUID (Arg0))
                {
                    Return (^XHC.POSC (Arg1, Arg2, Arg3))
                }
                ElseIf (_OSI ("Windows 2012"))
                {
                    If ((XCNT == Zero))
                    {
                        ^XHC.XSEL ()
                        XCNT++
                    }
                }

                CDW1 |= 0x04
                Return (Local0)
            }

            Scope (\_SB.PCI0)
            {
                Method (AR00, 0, NotSerialized)
                {
                    Return (^^AR00) /* \_SB_.AR00 */
                }

                Method (PR00, 0, NotSerialized)
                {
                    Return (^^PR00) /* \_SB_.PR00 */
                }

                Method (AR02, 0, NotSerialized)
                {
                    Return (^^AR02) /* \_SB_.AR02 */
                }

                Method (PR02, 0, NotSerialized)
                {
                    Return (^^PR02) /* \_SB_.PR02 */
                }

                Method (AR04, 0, NotSerialized)
                {
                    Return (^^AR04) /* \_SB_.AR04 */
                }

                Method (PR04, 0, NotSerialized)
                {
                    Return (^^PR04) /* \_SB_.PR04 */
                }

                Method (AR05, 0, NotSerialized)
                {
                    Return (^^AR05) /* \_SB_.AR05 */
                }

                Method (PR05, 0, NotSerialized)
                {
                    Return (^^PR05) /* \_SB_.PR05 */
                }

                Method (AR06, 0, NotSerialized)
                {
                    Return (^^AR06) /* \_SB_.AR06 */
                }

                Method (PR06, 0, NotSerialized)
                {
                    Return (^^PR06) /* \_SB_.PR06 */
                }

                Method (AR07, 0, NotSerialized)
                {
                    Return (^^AR07) /* \_SB_.AR07 */
                }

                Method (PR07, 0, NotSerialized)
                {
                    Return (^^PR07) /* \_SB_.PR07 */
                }

                Method (AR08, 0, NotSerialized)
                {
                    Return (^^AR08) /* \_SB_.AR08 */
                }

                Method (PR08, 0, NotSerialized)
                {
                    Return (^^PR08) /* \_SB_.PR08 */
                }

                Method (AR09, 0, NotSerialized)
                {
                    Return (^^AR09) /* \_SB_.AR09 */
                }

                Method (PR09, 0, NotSerialized)
                {
                    Return (^^PR09) /* \_SB_.PR09 */
                }

                Method (AR0A, 0, NotSerialized)
                {
                    Return (^^AR0A) /* \_SB_.AR0A */
                }

                Method (PR0A, 0, NotSerialized)
                {
                    Return (^^PR0A) /* \_SB_.PR0A */
                }

                Method (AR0B, 0, NotSerialized)
                {
                    Return (^^AR0B) /* \_SB_.AR0B */
                }

                Method (PR0B, 0, NotSerialized)
                {
                    Return (^^PR0B) /* \_SB_.PR0B */
                }
            }
        }

        Device (LNKA)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PARC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,10,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLA, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLA, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PARC & 0x0F))
                Return (RTLA) /* \_SB_.LNKA._CRS.RTLA */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PARC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PARC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKB)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x02)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PBRC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,11,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLB, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLB, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PBRC & 0x0F))
                Return (RTLB) /* \_SB_.LNKB._CRS.RTLB */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PBRC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PBRC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKC)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x03)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PCRC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,10,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLC, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLC, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PCRC & 0x0F))
                Return (RTLC) /* \_SB_.LNKC._CRS.RTLC */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PCRC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PCRC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKD)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x04)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PDRC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,11,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLD, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLD, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PDRC & 0x0F))
                Return (RTLD) /* \_SB_.LNKD._CRS.RTLD */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PDRC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PDRC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKE)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x05)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PERC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,10,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLE, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLE, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PERC & 0x0F))
                Return (RTLE) /* \_SB_.LNKE._CRS.RTLE */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PERC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PERC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKF)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x06)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PFRC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,11,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLF, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLF, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PFRC & 0x0F))
                Return (RTLF) /* \_SB_.LNKF._CRS.RTLF */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PFRC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PFRC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKG)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x07)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PGRC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,10,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLG, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLG, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PGRC & 0x0F))
                Return (RTLG) /* \_SB_.LNKG._CRS.RTLG */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PGRC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PGRC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }

        Device (LNKH)
        {
            Name (_HID, EisaId ("PNP0C0F") /* PCI Interrupt Link Device */)  // _HID: Hardware ID
            Name (_UID, 0x08)  // _UID: Unique ID
            Method (_DIS, 0, Serialized)  // _DIS: Disable Device
            {
                PHRC |= 0x80
            }

            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IRQ (Level, ActiveLow, Shared, )
                    {1,3,4,5,6,7,11,12,14,15}
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                Name (RTLH, ResourceTemplate ()
                {
                    IRQ (Level, ActiveLow, Shared, )
                        {}
                })
                CreateWordField (RTLH, One, IRQ0)
                IRQ0 = Zero
                IRQ0 = (One << (PHRC & 0x0F))
                Return (RTLH) /* \_SB_.LNKH._CRS.RTLH */
            }

            Method (_SRS, 1, Serialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, One, IRQ0)
                FindSetRightBit (IRQ0, Local0)
                Local0--
                PHRC = Local0
            }

            Method (_STA, 0, Serialized)  // _STA: Status
            {
                If ((PHRC & 0x80))
                {
                    Return (0x09)
                }
                Else
                {
                    Return (0x0B)
                }
            }
        }
    }

    Scope (_SB.PCI0)
    {
        Device (PDRC)
        {
            Name (_HID, EisaId ("PNP0C02") /* PNP Motherboard Resources */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Name (BUF0, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00004000,         // Address Length
                    _Y10)
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00008000,         // Address Length
                    _Y13)
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00001000,         // Address Length
                    _Y14)
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00001000,         // Address Length
                    _Y15)
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00000000,         // Address Length
                    _Y16)
                Memory32Fixed (ReadWrite,
                    0xFED20000,         // Address Base
                    0x00020000,         // Address Length
                    )
                Memory32Fixed (ReadOnly,
                    0xFED90000,         // Address Base
                    0x00004000,         // Address Length
                    )
                Memory32Fixed (ReadWrite,
                    0xFED40000,         // Address Base
                    0x00005000,         // Address Length
                    _Y12)
                Memory32Fixed (ReadWrite,
                    0xFED45000,         // Address Base
                    0x0004B000,         // Address Length
                    )
                Memory32Fixed (ReadOnly,
                    0xFF000000,         // Address Base
                    0x01000000,         // Address Length
                    )
                Memory32Fixed (ReadOnly,
                    0xFEE00000,         // Address Base
                    0x00100000,         // Address Length
                    )
                Memory32Fixed (ReadWrite,
                    0xFEF00000,         // Address Base
                    0x00100000,         // Address Length
                    )
                Memory32Fixed (ReadWrite,
                    0x00000000,         // Address Base
                    0x00001000,         // Address Length
                    _Y11)
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y10._BAS, RBR0)  // _BAS: Base Address
                RBR0 = (RCBA << 0x0E)
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y11._BAS, TBR0)  // _BAS: Base Address
                TBR0 = TBAB /* \TBAB */
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y11._LEN, TBLN)  // _LEN: Length
                If ((TBAB == Zero))
                {
                    TBLN = Zero
                }

                If (((^^LPCB.TPM.ACCS != 0xFF) && (TPMP == One)))
                {
                    CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y12._LEN, TPML)  // _LEN: Length
                    TPML = Zero
                }

                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y13._BAS, MBR0)  // _BAS: Base Address
                MBR0 = (MHBR << 0x0F)
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y14._BAS, DBR0)  // _BAS: Base Address
                DBR0 = (DIBR << 0x0C)
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y15._BAS, EBR0)  // _BAS: Base Address
                EBR0 = (EPBR << 0x0C)
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y16._BAS, XBR0)  // _BAS: Base Address
                XBR0 = (PXBR << 0x1A)
                CreateDWordField (BUF0, \_SB.PCI0.PDRC._Y16._LEN, XSZ0)  // _LEN: Length
                XSZ0 = (0x10000000 >> PXSZ) /* \_SB_.PCI0.PXSZ */
                Return (BUF0) /* \_SB_.PCI0.PDRC.BUF0 */
            }
        }

        Device (MBIO)
        {
            Name (_HID, EisaId ("PNP0C02") /* PNP Motherboard Resources */)  // _HID: Hardware ID
            Name (_UID, 0x02)  // _UID: Unique ID
            Name (BUF0, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0010,             // Range Minimum
                    0x0010,             // Range Maximum
                    0x01,               // Alignment
                    0x10,               // Length
                    )
                IO (Decode16,
                    0x0024,             // Range Minimum
                    0x0024,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0028,             // Range Minimum
                    0x0028,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x002C,             // Range Minimum
                    0x002C,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x002E,             // Range Minimum
                    0x002E,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0030,             // Range Minimum
                    0x0030,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0034,             // Range Minimum
                    0x0034,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0038,             // Range Minimum
                    0x0038,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x003C,             // Range Minimum
                    0x003C,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x004E,             // Range Minimum
                    0x004E,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0050,             // Range Minimum
                    0x0050,             // Range Maximum
                    0x01,               // Alignment
                    0x04,               // Length
                    )
                IO (Decode16,
                    0x0061,             // Range Minimum
                    0x0061,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0063,             // Range Minimum
                    0x0063,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0065,             // Range Minimum
                    0x0065,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0067,             // Range Minimum
                    0x0067,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0072,             // Range Minimum
                    0x0072,             // Range Maximum
                    0x01,               // Alignment
                    0x06,               // Length
                    )
                IO (Decode16,
                    0x0080,             // Range Minimum
                    0x0080,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0090,             // Range Minimum
                    0x0090,             // Range Maximum
                    0x01,               // Alignment
                    0x10,               // Length
                    )
                IO (Decode16,
                    0x0092,             // Range Minimum
                    0x0092,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x00A4,             // Range Minimum
                    0x00A4,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00A8,             // Range Minimum
                    0x00A8,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00AC,             // Range Minimum
                    0x00AC,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B0,             // Range Minimum
                    0x00B0,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B2,             // Range Minimum
                    0x00B2,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B4,             // Range Minimum
                    0x00B4,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B8,             // Range Minimum
                    0x00B8,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00BC,             // Range Minimum
                    0x00BC,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0400,             // Range Minimum
                    0x0400,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0x0480,             // Range Minimum
                    0x0480,             // Range Maximum
                    0x01,               // Alignment
                    0x10,               // Length
                    )
                IO (Decode16,
                    0x04D0,             // Range Minimum
                    0x04D0,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0500,             // Range Minimum
                    0x0500,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0x1640,             // Range Minimum
                    0x1640,             // Range Maximum
                    0x01,               // Alignment
                    0x10,               // Length
                    )
                IO (Decode16,
                    0xF800,             // Range Minimum
                    0xF800,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0xF880,             // Range Minimum
                    0xF880,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0xFC00,             // Range Minimum
                    0xFC00,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0xFC80,             // Range Minimum
                    0xFC80,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0xFD00,             // Range Minimum
                    0xFD00,             // Range Maximum
                    0x01,               // Alignment
                    0x80,               // Length
                    )
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y17)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y18)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y19)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y1A)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y1B)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y1C)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y1D)
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x00,               // Length
                    _Y1E)
            })
            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y17._MIN, RMN0)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y17._MAX, RMX0)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y17._LEN, LEN0)  // _LEN: Length
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y18._MIN, RMNA)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y18._MAX, RMXA)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y18._LEN, LENA)  // _LEN: Length
                If (IT0E)
                {
                    RMN0 = (IT0A << 0x02)
                    RMX0 = RMN0 /* \_SB_.PCI0.MBIO._CRS.RMN0 */
                    Local0 = ((Local0 = (IT0M << 0x02)) | 0x03)
                    Local0 += One
                    If ((Local0 <= 0x80))
                    {
                        LEN0 = Local0
                    }
                    Else
                    {
                        LEN0 = 0x80
                        RMNA = (RMN0 + LEN0) /* \_SB_.PCI0.MBIO._CRS.LEN0 */
                        RMXA = RMNA /* \_SB_.PCI0.MBIO._CRS.RMNA */
                        LENA = (Local0 - 0x80)
                    }
                }

                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y19._MIN, RMN1)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y19._MAX, RMX1)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y19._LEN, LEN1)  // _LEN: Length
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1A._MIN, RMNB)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1A._MAX, RMXB)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y1A._LEN, LENB)  // _LEN: Length
                If (IT1E)
                {
                    RMN1 = (IT1A << 0x02)
                    RMX1 = RMN1 /* \_SB_.PCI0.MBIO._CRS.RMN1 */
                    Local0 = ((Local0 = (IT1M << 0x02)) | 0x03)
                    Local0 += One
                    If ((Local0 <= 0x80))
                    {
                        LEN1 = Local0
                    }
                    Else
                    {
                        LEN1 = 0x80
                        RMNB = (RMN1 + LEN1) /* \_SB_.PCI0.MBIO._CRS.LEN1 */
                        RMXB = RMNB /* \_SB_.PCI0.MBIO._CRS.RMNB */
                        LENB = (Local0 - 0x80)
                    }
                }

                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1B._MIN, RMN2)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1B._MAX, RMX2)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y1B._LEN, LEN2)  // _LEN: Length
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1C._MIN, RMNC)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1C._MAX, RMXC)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y1C._LEN, LENC)  // _LEN: Length
                If (IT2E)
                {
                    RMN2 = (IT2A << 0x02)
                    RMX2 = RMN2 /* \_SB_.PCI0.MBIO._CRS.RMN2 */
                    Local0 = ((Local0 = (IT2M << 0x02)) | 0x03)
                    Local0 += One
                    If ((Local0 <= 0x80))
                    {
                        LEN2 = Local0
                    }
                    Else
                    {
                        LEN2 = 0x80
                        RMNC = (RMN2 + LEN2) /* \_SB_.PCI0.MBIO._CRS.LEN2 */
                        RMXC = RMNC /* \_SB_.PCI0.MBIO._CRS.RMNC */
                        LENC = (Local0 - 0x80)
                    }
                }

                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1D._MIN, RMN3)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1D._MAX, RMX3)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y1D._LEN, LEN3)  // _LEN: Length
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1E._MIN, RMND)  // _MIN: Minimum Base Address
                CreateWordField (BUF0, \_SB.PCI0.MBIO._Y1E._MAX, RMXD)  // _MAX: Maximum Base Address
                CreateByteField (BUF0, \_SB.PCI0.MBIO._Y1E._LEN, LEND)  // _LEN: Length
                If (IT3E)
                {
                    RMN3 = (IT3A << 0x02)
                    RMX3 = RMN3 /* \_SB_.PCI0.MBIO._CRS.RMN3 */
                    Local0 = ((Local0 = (IT3M << 0x02)) | 0x03)
                    Local0 += One
                    If ((Local0 <= 0x80))
                    {
                        LEN3 = Local0
                    }
                    Else
                    {
                        LEN3 = 0x80
                        RMND = (RMN3 + LEN3) /* \_SB_.PCI0.MBIO._CRS.LEN3 */
                        RMXD = RMND /* \_SB_.PCI0.MBIO._CRS.RMND */
                        LEND = (Local0 - 0x80)
                    }
                }

                Return (BUF0) /* \_SB_.PCI0.MBIO.BUF0 */
            }
        }

        Device (P0P2)
        {
            Method (_ADR, 0, NotSerialized)  // _ADR: Address
            {
                Return (0x00010000)
            }

            Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
            {
                If (PICM)
                {
                    Return (AR02 ())
                }

                Return (PR02 ())
            }

            Device (PEGP)
            {
                Name (_ADR, 0xFFFF)  // _ADR: Address
            }
        }

        Device (GFX0)
        {
            Name (_ADR, 0x00020000)  // _ADR: Address
            Scope (\)
            {
                Name (WLCD, Zero)
                Name (WCRT, Zero)
                Name (WDVI, Zero)
                Name (WDP, Zero)
                Name (WDPD, Zero)
                Name (WDDM, Zero)
                Name (WDDD, Zero)
                Name (WHDM, Zero)
            }

            Name (F10T, Package (0x1E)
            {
                One, 
                0x02, 
                0x03, 
                0x04, 
                0x05, 
                0x08, 
                0x09, 
                0x20, 
                0x21, 
                0x10, 
                0x11, 
                0x40, 
                0x41, 
                0x80, 
                0x81, 
                One, 
                0x02, 
                0x03, 
                0x04, 
                0x05, 
                0x08, 
                0x09, 
                0x20, 
                0x21, 
                0x10, 
                0x11, 
                0x40, 
                0x41, 
                0x80, 
                0x81
            })
            Name (NDID, Zero)
            Name (PKID, Zero)
            Name (DID1, 0x80000100)
            Name (DID2, 0x80000400)
            Name (DID3, Zero)
            Name (DID4, Zero)
            Name (DID5, 0x80000300)
            Name (DID6, Zero)
            Name (DID7, Zero)
            Name (DID8, Zero)
            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                CLID = (~LLVL & One)
                LCDS = LLVL /* \LLVL */
            }

            Method (PHTK, 0, NotSerialized)
            {
                DSWF = Zero
            }

            Method (AHTK, 0, NotSerialized)
            {
                If ((((ADOS & 0x03) == Zero) && DSWF))
                {
                    GHDS (Zero)
                }
            }

            Method (_DOS, 1, NotSerialized)  // _DOS: Disable Output Switching
            {
                ADOS = (Arg0 & 0x07)
            }

            Method (_DOD, 0, NotSerialized)  // _DOD: Display Output Devices
            {
                NDID = 0x08
                DID1 = SDDL (DID1)
                DID2 = SDDL (DID2)
                DID3 = SDDL (DID3)
                DID4 = SDDL (DID4)
                DID5 = SDDL (DID5)
                DID6 = SDDL (DID6)
                DID7 = SDDL (DID7)
                DID8 = SDDL (DID8)
                PKID = Zero
                If ((NDID == One))
                {
                    Name (TMP1, Package (0x01)
                    {
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP1 [Zero] = (0x00010000 | DID1)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID2)
                    {
                        TMP1 [Zero] = (0x00010000 | DID2)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID3)
                    {
                        TMP1 [Zero] = (0x00010000 | DID3)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID4)
                    {
                        TMP1 [Zero] = (0x00010000 | DID4)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID5)
                    {
                        TMP1 [Zero] = (0x00010000 | DID5)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID6)
                    {
                        TMP1 [Zero] = (0x00010000 | DID6)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID7)
                    {
                        TMP1 [Zero] = (0x00010000 | DID7)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }

                    If (DID8)
                    {
                        TMP1 [Zero] = (0x00010000 | DID8)
                        Return (TMP1) /* \_SB_.PCI0.GFX0._DOD.TMP1 */
                    }
                }

                If ((NDID == 0x02))
                {
                    Name (TMP2, Package (0x02)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP2 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP2 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP2 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP2 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP2 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP2 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP2 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP2 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP2) /* \_SB_.PCI0.GFX0._DOD.TMP2 */
                }

                If ((NDID == 0x03))
                {
                    Name (TMP3, Package (0x03)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP3 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP3 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP3 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP3 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP3 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP3 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP3 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP3 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP3) /* \_SB_.PCI0.GFX0._DOD.TMP3 */
                }

                If ((NDID == 0x04))
                {
                    Name (TMP4, Package (0x04)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP4 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP4 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP4 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP4 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP4 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP4 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP4 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP4 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP4) /* \_SB_.PCI0.GFX0._DOD.TMP4 */
                }

                If ((NDID == 0x05))
                {
                    Name (TMP5, Package (0x05)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP5 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP5 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP5 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP5 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP5 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP5 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP5 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP5 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP5) /* \_SB_.PCI0.GFX0._DOD.TMP5 */
                }

                If ((NDID == 0x06))
                {
                    Name (TMP6, Package (0x06)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP6 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP6 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP6 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP6 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP6 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP6 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP6 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP6 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP6) /* \_SB_.PCI0.GFX0._DOD.TMP6 */
                }

                If ((NDID == 0x07))
                {
                    Name (TMP7, Package (0x07)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP7 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP7 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP7 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP7 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP7 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP7 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP7 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP7 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP7) /* \_SB_.PCI0.GFX0._DOD.TMP7 */
                }

                If ((NDID == 0x08))
                {
                    Name (TMP8, Package (0x08)
                    {
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF, 
                        0xFFFFFFFF
                    })
                    If (DID1)
                    {
                        TMP8 [PKID] = (0x00010000 | DID1)
                        PKID++
                    }

                    If (DID2)
                    {
                        TMP8 [PKID] = (0x00010000 | DID2)
                        PKID++
                    }

                    If (DID3)
                    {
                        TMP8 [PKID] = (0x00010000 | DID3)
                        PKID++
                    }

                    If (DID4)
                    {
                        TMP8 [PKID] = (0x00010000 | DID4)
                        PKID++
                    }

                    If (DID5)
                    {
                        TMP8 [PKID] = (0x00010000 | DID5)
                        PKID++
                    }

                    If (DID6)
                    {
                        TMP8 [PKID] = (0x00010000 | DID6)
                        PKID++
                    }

                    If (DID7)
                    {
                        TMP8 [PKID] = (0x00010000 | DID7)
                        PKID++
                    }

                    If (DID8)
                    {
                        TMP8 [PKID] = (0x00010000 | DID8)
                    }

                    Return (TMP8) /* \_SB_.PCI0.GFX0._DOD.TMP8 */
                }

                Return (Package (0x01)
                {
                    0x0400
                })
            }

            Device (CRT)
            {
                Method (_ADR, 0, NotSerialized)  // _ADR: Address
                {
                    Return (0x0100)
                }

                Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                {
                    Return (CDDS (DID1))
                }

                Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                {
                    NDDS ()
                    Return (WCRT) /* \WCRT */
                }

                Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                {
                    Noop
                }
            }

            Device (LCD)
            {
                Method (_ADR, 0, NotSerialized)  // _ADR: Address
                {
                    Return (0x0400)
                }

                Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                {
                    Return (CDDS (DID2))
                }

                Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                {
                    NDDS ()
                    Return (WLCD) /* \WLCD */
                }

                Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                {
                    Noop
                }
            }

            Device (HDMI)
            {
                Method (_ADR, 0, NotSerialized)  // _ADR: Address
                {
                    Return (0x0300)
                }

                Method (_DCS, 0, NotSerialized)  // _DCS: Display Current Status
                {
                    Return (CDDS (DID5))
                }

                Method (_DGS, 0, NotSerialized)  // _DGS: Display Graphics State
                {
                    NDDS ()
                    Return (WHDM) /* \WHDM */
                }

                Method (_DSS, 1, NotSerialized)  // _DSS: Device Set State
                {
                    Noop
                }
            }

            Method (SDDL, 1, NotSerialized)
            {
                If (!Arg0)
                {
                    NDID--
                    Return (Zero)
                }

                Local0 = (Arg0 & 0x0F0F)
                Local3 = (Arg0 & 0xFFFF)
                Local1 = (0x80000000 | Local3)
                If ((DIDL == Local0))
                {
                    Return (Local1)
                }

                If ((DDL2 == Local0))
                {
                    Return (Local1)
                }

                If ((DDL3 == Local0))
                {
                    Return (Local1)
                }

                If ((DDL4 == Local0))
                {
                    Return (Local1)
                }

                If ((DDL5 == Local0))
                {
                    Return (Local1)
                }

                If ((DDL6 == Local0))
                {
                    Return (Local1)
                }

                If ((DDL7 == Local0))
                {
                    Return (Local1)
                }

                If ((DDL8 == Local0))
                {
                    Return (Local1)
                }

                NDID--
                Return (Zero)
            }

            Method (CDDS, 1, NotSerialized)
            {
                If (!Arg0)
                {
                    Return (Zero)
                }

                If ((CADL == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL2 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL3 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL4 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL5 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL6 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL7 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                If ((CAL8 == (Arg0 & 0x0F0F)))
                {
                    Return (0x1F)
                }

                Return (0x1D)
            }

            Method (CPDS, 1, NotSerialized)
            {
                If (!Arg0)
                {
                    Return (Zero)
                }

                If ((CPDL == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL2 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL3 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL4 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL5 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL6 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL7 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                If ((CPL8 == (Arg0 & 0x0F0F)))
                {
                    Return (One)
                }

                Return (Zero)
            }

            Method (NDDS, 0, NotSerialized)
            {
                If ((DSWF == One))
                {
                    If (CPDS (DID1))
                    {
                        ACRT = One
                    }
                    Else
                    {
                        ACRT = Zero
                    }

                    If (CPDS (DID2))
                    {
                        ALCD = One
                    }
                    Else
                    {
                        ALCD = Zero
                    }

                    If (CPDS (DID3))
                    {
                        ADP = One
                    }
                    Else
                    {
                        ADP = Zero
                    }

                    If (CPDS (DID4))
                    {
                        ADVI = One
                    }
                    Else
                    {
                        ADVI = Zero
                    }

                    If (CPDS (DID5))
                    {
                        AHDM = One
                    }
                    Else
                    {
                        AHDM = Zero
                    }

                    If (CPDS (DID6))
                    {
                        ADPD = One
                    }
                    Else
                    {
                        ADPD = Zero
                    }

                    If (CPDS (DID7))
                    {
                        ADDM = One
                    }
                    Else
                    {
                        ADDM = Zero
                    }

                    If (CPDS (DID8))
                    {
                        ADDD = One
                    }
                    Else
                    {
                        ADDD = Zero
                    }

                    If ((CDDS (DID1) == 0x1F))
                    {
                        CCRT = One
                    }
                    Else
                    {
                        CCRT = Zero
                    }

                    If ((CDDS (DID2) == 0x1F))
                    {
                        CLCD = One
                    }
                    Else
                    {
                        CLCD = Zero
                    }

                    If ((CDDS (DID3) == 0x1F))
                    {
                        CDP = One
                    }
                    Else
                    {
                        CDP = Zero
                    }

                    If ((CDDS (DID4) == 0x1F))
                    {
                        CDVI = One
                    }
                    Else
                    {
                        CDVI = Zero
                    }

                    If ((CDDS (DID5) == 0x1F))
                    {
                        CHDM = One
                    }
                    Else
                    {
                        CHDM = Zero
                    }

                    If ((CDDS (DID6) == 0x1F))
                    {
                        CDPD = One
                    }
                    Else
                    {
                        CDPD = Zero
                    }

                    If ((CDDS (DID7) == 0x1F))
                    {
                        CDDM = One
                    }
                    Else
                    {
                        CDDM = Zero
                    }

                    If ((CDDS (DID8) == 0x1F))
                    {
                        CDDD = One
                    }
                    Else
                    {
                        CDDD = Zero
                    }

                    Local0 = (CLCD << Zero)
                    Local0 |= (CCRT << One)
                    Local0 |= (CDVI << 0x02)
                    Local0 |= (CDP << 0x03)
                    Local0 |= (CDPD << 0x04)
                    Local0 |= (CDDM << 0x05)
                    Local0 |= (CDDD << 0x06)
                    Local0 |= (CHDM << 0x07)
                    Local1 = (ALCD << Zero)
                    Local1 |= (ACRT << One)
                    Local1 |= (ADVI << 0x02)
                    Local1 |= (ADP << 0x03)
                    Local1 |= (ADPD << 0x04)
                    Local1 |= (ADDM << 0x05)
                    Local1 |= (ADDD << 0x06)
                    Local1 |= (AHDM << 0x07)
                    Local2 = Zero
                    Local3 = 0xFF
                    While (((Local2 < 0x23) && (Local3 == 0xFF)))
                    {
                        If ((DerefOf (F10T [Local2]) == Local0))
                        {
                            Local3 = (Local2 + One)
                        }

                        Local2++
                    }

                    Local2 = 0xFF
                    If ((Local3 != 0xFF))
                    {
                        While (((Local3 < 0x23) && (Local2 == 0xFF)))
                        {
                            If (((DerefOf (F10T [Local3]) & Local1) == DerefOf (
                                F10T [Local3])))
                            {
                                Local2 = DerefOf (F10T [Local3])
                            }

                            Local3++
                        }
                    }

                    If ((Local2 == 0xFF))
                    {
                        If (ALCD)
                        {
                            Local2 = One
                        }
                        ElseIf (ACRT)
                        {
                            Local2 = 0x02
                        }
                        ElseIf (ADVI)
                        {
                            Local2 = 0x04
                        }
                        ElseIf (ADP)
                        {
                            Local2 = 0x08
                        }
                        ElseIf (ADPD)
                        {
                            Local2 = 0x10
                        }
                        ElseIf (ADDM)
                        {
                            Local2 = 0x20
                        }
                        ElseIf (ADDD)
                        {
                            Local2 = 0x40
                        }
                        ElseIf (AHDM)
                        {
                            Local2 = 0x80
                        }
                        Else
                        {
                            Local2 = 0x02
                        }
                    }

                    WLCD = ((Local2 >> Zero) & One)
                    WCRT = ((Local2 >> One) & One)
                    WDVI = ((Local2 >> 0x02) & One)
                    WDP = ((Local2 >> 0x03) & One)
                    WDPD = ((Local2 >> 0x04) & One)
                    WDDM = ((Local2 >> 0x05) & One)
                    WDDD = ((Local2 >> 0x06) & One)
                    WHDM = ((Local2 >> 0x07) & One)
                }

                DSWF &= 0x02
            }

            Scope (^^PCI0)
            {
                OperationRegion (MCHP, PCI_Config, 0x40, 0xC0)
                Field (MCHP, AnyAcc, NoLock, Preserve)
                {
                    Offset (0x60), 
                    TASM,   10, 
                    Offset (0x62)
                }
            }

            OperationRegion (IGDP, PCI_Config, 0x40, 0xC0)
            Field (IGDP, AnyAcc, NoLock, Preserve)
            {
                Offset (0x12), 
                    ,   1, 
                GIVD,   1, 
                    ,   2, 
                GUMA,   3, 
                Offset (0x14), 
                    ,   4, 
                GMFN,   1, 
                Offset (0x18), 
                Offset (0xA4), 
                ASLE,   8, 
                Offset (0xA8), 
                GSSE,   1, 
                GSSB,   14, 
                GSES,   1, 
                Offset (0xB0), 
                    ,   12, 
                CDVL,   1, 
                Offset (0xB2), 
                Offset (0xB5), 
                LBPC,   8, 
                Offset (0xBC), 
                ASLS,   32
            }

            OperationRegion (IGDM, SystemMemory, ASLB, 0x2000)
            Field (IGDM, AnyAcc, NoLock, Preserve)
            {
                SIGN,   128, 
                SIZE,   32, 
                OVER,   32, 
                SVER,   256, 
                VVER,   128, 
                GVER,   128, 
                MBOX,   32, 
                DMOD,   32, 
                Offset (0x100), 
                DRDY,   32, 
                CSTS,   32, 
                CEVT,   32, 
                Offset (0x120), 
                DIDL,   32, 
                DDL2,   32, 
                DDL3,   32, 
                DDL4,   32, 
                DDL5,   32, 
                DDL6,   32, 
                DDL7,   32, 
                DDL8,   32, 
                CPDL,   32, 
                CPL2,   32, 
                CPL3,   32, 
                CPL4,   32, 
                CPL5,   32, 
                CPL6,   32, 
                CPL7,   32, 
                CPL8,   32, 
                CADL,   32, 
                CAL2,   32, 
                CAL3,   32, 
                CAL4,   32, 
                CAL5,   32, 
                CAL6,   32, 
                CAL7,   32, 
                CAL8,   32, 
                NADL,   32, 
                NDL2,   32, 
                NDL3,   32, 
                NDL4,   32, 
                NDL5,   32, 
                NDL6,   32, 
                NDL7,   32, 
                NDL8,   32, 
                ASLP,   32, 
                TIDX,   32, 
                CHPD,   32, 
                CLID,   32, 
                CDCK,   32, 
                SXSW,   32, 
                EVTS,   32, 
                CNOT,   32, 
                NRDY,   32, 
                Offset (0x200), 
                SCIE,   1, 
                GEFC,   4, 
                GXFC,   3, 
                GESF,   8, 
                Offset (0x204), 
                PARM,   32, 
                DSLP,   32, 
                Offset (0x300), 
                ARDY,   32, 
                ASLC,   32, 
                TCHE,   32, 
                ALSI,   32, 
                BCLP,   32, 
                PFIT,   32, 
                CBLV,   32, 
                BCLM,   320, 
                CPFM,   32, 
                EPFM,   32, 
                PLUT,   592, 
                PFMB,   32, 
                CCDV,   32, 
                PCFT,   32, 
                Offset (0x400), 
                GVD1,   49152, 
                PHED,   32, 
                BDDC,   2048
            }

            Name (DBTB, Package (0x15)
            {
                Zero, 
                0x07, 
                0x38, 
                0x01C0, 
                0x0E00, 
                0x3F, 
                0x01C7, 
                0x0E07, 
                0x01F8, 
                0x0E38, 
                0x0FC0, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                Zero, 
                0x7000, 
                0x7007, 
                0x7038, 
                0x71C0, 
                0x7E00
            })
            Name (CDCT, Package (0x05)
            {
                Package (0x02)
                {
                    0xE4, 
                    0x0140
                }, 

                Package (0x02)
                {
                    0xDE, 
                    0x014D
                }, 

                Package (0x02)
                {
                    0xDE, 
                    0x014D
                }, 

                Package (0x02)
                {
                    Zero, 
                    Zero
                }, 

                Package (0x02)
                {
                    0xDE, 
                    0x014D
                }
            })
            Name (SUCC, One)
            Name (NVLD, 0x02)
            Name (CRIT, 0x04)
            Name (NCRT, 0x06)
            Method (GSCI, 0, Serialized)
            {
                Method (GBDA, 0, Serialized)
                {
                    If ((GESF == Zero))
                    {
                        PARM = 0x0679
                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == One))
                    {
                        PARM = Zero
                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x04))
                    {
                        PARM &= 0xEFFF0000
                        PARM &= (DerefOf (DBTB [IBTT]) << 0x10)
                        PARM |= IBTT /* \_SB_.PCI0.GFX0.PARM */
                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x05))
                    {
                        PARM = IPSC /* \IPSC */
                        PARM |= (IPAT << 0x08)
                        PARM += 0x0100
                        PARM |= (LLVL << 0x10)
                        PARM += 0x00010000
                        PARM |= (IBIA << 0x14)
                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x06))
                    {
                        PARM = ITVF /* \ITVF */
                        PARM |= (ITVM << 0x04)
                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x07))
                    {
                        PARM = GIVD /* \_SB_.PCI0.GFX0.GIVD */
                        PARM ^= One
                        PARM |= (GMFN << One)
                        PARM |= 0x1800
                        PARM |= (IDMS << 0x11)
                        PARM |= (DerefOf (DerefOf (CDCT [HVCO]) [CDVL]) << 
                            0x15) /* \_SB_.PCI0.GFX0.PARM */
                        GESF = One
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x0A))
                    {
                        PARM = Zero
                        If (ISSC)
                        {
                            PARM |= 0x03
                        }

                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x0B))
                    {
                        PARM = KSV0 /* \KSV0 */
                        GESF = KSV1 /* \KSV1 */
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    GESF = Zero
                    Return (CRIT) /* \_SB_.PCI0.GFX0.CRIT */
                }

                Method (SBCB, 0, Serialized)
                {
                    If ((GESF == Zero))
                    {
                        PARM = Zero
                        PARM = 0x000F87FD
                        GESF = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x07))
                    {
                        If ((PARM == Zero))
                        {
                            Local0 = CLID /* \_SB_.PCI0.GFX0.CLID */
                            If ((0x80000000 & Local0))
                            {
                                CLID &= 0x0F
                                GLID (CLID)
                            }
                        }

                        GESF = Zero
                        PARM = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    If ((GESF == 0x14))
                    {
                        PAVP = (PARM & 0x0F)
                        GESF = Zero
                        PARM = Zero
                        Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                    }

                    GESF = Zero
                    Return (SUCC) /* \_SB_.PCI0.GFX0.SUCC */
                }

                If ((GEFC == 0x04))
                {
                    GXFC = GBDA ()
                }

                If ((GEFC == 0x06))
                {
                    GXFC = SBCB ()
                }

                GEFC = Zero
                SCIS = One
                GSSE = Zero
                SCIE = Zero
                Return (Zero)
            }

            Method (PDRD, 0, NotSerialized)
            {
                If (!DRDY)
                {
                    Sleep (ASLP)
                }

                Return (!DRDY)
            }

            Method (PSTS, 0, NotSerialized)
            {
                If ((CSTS > 0x02))
                {
                    Sleep (ASLP)
                }

                Return ((CSTS == 0x03))
            }

            Method (GNOT, 2, NotSerialized)
            {
                If (PDRD ())
                {
                    Return (One)
                }

                CEVT = Arg0
                CSTS = 0x03
                If (((CHPD == Zero) && (Arg1 == Zero)))
                {
                    If (((OSYS > 0x07D0) || (OSYS < 0x07D6)))
                    {
                        Notify (PCI0, Arg1)
                    }
                    Else
                    {
                        Notify (GFX0, Arg1)
                    }
                }

                Sleep (0x02EE)
                Notify (GFX0, 0x80) // Status Change
                Return (Zero)
            }

            Method (GHDS, 1, NotSerialized)
            {
                TIDX = Arg0
                Return (GNOT (One, Zero))
            }

            Method (GLID, 1, NotSerialized)
            {
                If ((Arg0 == One))
                {
                    CLID = 0x03
                }
                Else
                {
                    CLID = Arg0
                }

                Return (GNOT (0x02, Zero))
            }

            Method (GDCK, 1, NotSerialized)
            {
                CDCK = Arg0
                Return (GNOT (0x04, Zero))
            }

            Method (PARD, 0, NotSerialized)
            {
                If (!ARDY)
                {
                    Sleep (ASLP)
                }

                Return (!ARDY)
            }

            Method (AINT, 2, NotSerialized)
            {
                If (!(TCHE & (One << Arg0)))
                {
                    Return (One)
                }

                If (PARD ())
                {
                    Return (One)
                }

                If ((Arg0 == 0x02))
                {
                    If (CPFM)
                    {
                        Local0 = (CPFM & 0x0F)
                        Local1 = (EPFM & 0x0F)
                        If ((Local0 == One))
                        {
                            If ((Local1 & 0x06))
                            {
                                PFIT = 0x06
                            }
                            Else
                            {
                                PFIT = One
                            }
                        }

                        If ((Local0 == 0x06))
                        {
                            If ((Local1 & One))
                            {
                                PFIT = One
                            }
                            Else
                            {
                                PFIT = 0x06
                            }
                        }

                        If ((Local0 == 0x08))
                        {
                            If ((Local1 & One))
                            {
                                PFIT = One
                            }
                            ElseIf ((Local1 & 0x06))
                            {
                                PFIT = 0x06
                            }
                            Else
                            {
                                PFIT = 0x08
                            }
                        }
                    }
                    Else
                    {
                        PFIT ^= 0x07
                    }

                    PFIT |= 0x80000000
                    ASLC = 0x04
                }
                ElseIf ((Arg0 == One))
                {
                    BCLP = Arg1
                    BCLP |= 0x80000000
                    ASLC = 0x02
                }
                ElseIf ((Arg0 == Zero))
                {
                    ALSI = Arg1
                    ASLC = One
                }
                Else
                {
                    Return (One)
                }

                ASLE = One
                Return (Zero)
            }

            Method (SCIP, 0, NotSerialized)
            {
                If ((OVER != Zero))
                {
                    Return (!GSMI)
                }

                Return (Zero)
            }
        }

        Scope (GFX0)
        {
            Method (XLCD, 0, NotSerialized)
            {
                Return (One)
            }

            Method (XCRT, 0, NotSerialized)
            {
                Return (One)
            }

            Method (XDVI, 0, NotSerialized)
            {
                Return (One)
            }

            Method (XDP, 0, NotSerialized)
            {
                Return (One)
            }

            Method (XHDM, 0, NotSerialized)
            {
                Return (One)
            }
        }

        Device (LPCB)
        {
            Name (_ADR, 0x001F0000)  // _ADR: Address
            Method (BPRO, 0, NotSerialized)
            {
                If (BY1C)
                {
                    If (BYPR)
                    {
                        USBS = Zero
                        ZPOC = Zero
                        BY1O = Zero
                    }
                    Else
                    {
                        USBS = One
                        ZPOC = One
                        BY1O = One
                    }
                }

                BYPL = BYPR /* \BYPR */
            }
        }

        Device (EHC1)
        {
            Name (_ADR, 0x001D0000)  // _ADR: Address
            OperationRegion (U7CS, PCI_Config, 0x54, 0x04)
            Field (U7CS, DWordAcc, NoLock, Preserve)
            {
                    ,   15, 
                PMES,   1
            }

            Device (RHUB)
            {
                Name (_ADR, Zero)  // _ADR: Address
                Device (PRT0)
                {
                    Name (_ADR, One)  // _ADR: Address
                    Device (PRT0)
                    {
                        Name (_ADR, One)  // _ADR: Address
                    }

                    Device (PRT1)
                    {
                        Name (_ADR, 0x02)  // _ADR: Address
                    }

                    Device (PRT2)
                    {
                        Name (_ADR, 0x03)  // _ADR: Address
                    }

                    Device (PRT3)
                    {
                        Name (_ADR, 0x04)  // _ADR: Address
                    }

                    Device (PRT4)
                    {
                        Name (_ADR, 0x05)  // _ADR: Address
                    }

                    Device (PRT5)
                    {
                        Name (_ADR, 0x06)  // _ADR: Address
                    }

                    Device (PRT6)
                    {
                        Name (_ADR, 0x07)  // _ADR: Address
                    }

                    Device (PRT7)
                    {
                        Name (_ADR, 0x08)  // _ADR: Address
                    }
                }
            }
        }

        Device (EHC2)
        {
            Name (_ADR, 0x001A0000)  // _ADR: Address
            OperationRegion (UFCS, PCI_Config, 0x54, 0x04)
            Field (UFCS, DWordAcc, NoLock, Preserve)
            {
                    ,   15, 
                PMES,   1
            }

            Device (RHUB)
            {
                Name (_ADR, Zero)  // _ADR: Address
                Device (PRT0)
                {
                    Name (_ADR, One)  // _ADR: Address
                    Device (PRT0)
                    {
                        Name (_ADR, One)  // _ADR: Address
                    }

                    Device (PRT1)
                    {
                        Name (_ADR, 0x02)  // _ADR: Address
                    }

                    Device (PRT2)
                    {
                        Name (_ADR, 0x03)  // _ADR: Address
                    }

                    Device (PRT3)
                    {
                        Name (_ADR, 0x04)  // _ADR: Address
                    }

                    Device (PRT4)
                    {
                        Name (_ADR, 0x05)  // _ADR: Address
                    }

                    Device (PRT5)
                    {
                        Name (_ADR, 0x06)  // _ADR: Address
                    }
                }
            }
        }

        Device (XHC)
        {
            Name (_ADR, 0x00140000)  // _ADR: Address
            OperationRegion (XPRT, PCI_Config, 0x74, 0x6C)
            Field (XPRT, DWordAcc, NoLock, Preserve)
            {
                Offset (0x01), 
                PMEE,   1, 
                    ,   6, 
                PMES,   1, 
                Offset (0x5C), 
                PR2,    32, 
                PR2M,   32, 
                PR3,    32, 
                PR3M,   32
            }

            Name (XRST, Zero)
            Method (CUID, 1, Serialized)
            {
                If ((Arg0 == ToUUID ("7c9512a9-1705-4cb4-af7d-506a2423ab71") /* Unknown UUID */))
                {
                    Return (One)
                }

                Return (Zero)
            }

            Method (POSC, 3, Serialized)
            {
                CreateDWordField (Arg2, Zero, CDW1)
                CreateDWordField (Arg2, 0x08, CDW3)
                If ((Arg1 != One))
                {
                    CDW1 |= 0x08
                }

                If ((XHCI == Zero))
                {
                    CDW1 |= 0x02
                }

                If (!(CDW1 & One))
                {
                    If ((CDW3 & One))
                    {
                        ESEL ()
                    }
                    Else
                    {
                        XSEL ()
                    }
                }

                Return (Arg2)
            }

            Method (XSEL, 0, Serialized)
            {
                If ((((XHCI == 0x02) || (XHCI == 0x03)) || (XHCI == One)))
                {
                    XUSB = One
                    XRST = One
                    Local0 = Zero
                    Local0 = (PR3 & 0xFFFFFFF0)
                    Local0 |= XHPM /* \XHPM */
                    PR3 = (Local0 & PR3M) /* \_SB_.PCI0.XHC_.PR3M */
                    Local0 = Zero
                    Local0 = (PR2 & 0xFFFFFFF0)
                    Local0 |= XHPM /* \XHPM */
                    PR2 = (Local0 & PR2M) /* \_SB_.PCI0.XHC_.PR2M */
                }
            }

            Method (ESEL, 0, Serialized)
            {
                If (((XHCI == 0x02) || (XHCI == 0x03)))
                {
                    PR3 &= 0xFFFFFFF0
                    PR2 &= 0xFFFFFFF0
                    XUSB = Zero
                    XRST = Zero
                }
            }

            Method (XWAK, 0, Serialized)
            {
                If (((XUSB == One) || (XRST == One)))
                {
                    XSEL ()
                }
            }

            Method (_S3D, 0, NotSerialized)  // _S3D: S3 Device State
            {
                Return (0x02)
            }

            Method (_S4D, 0, NotSerialized)  // _S4D: S4 Device State
            {
                Return (0x02)
            }

            Device (RHUB)
            {
                Name (_ADR, Zero)  // _ADR: Address
                Device (HSP1)
                {
                    Name (_ADR, One)  // _ADR: Address
                }

                Device (HSP2)
                {
                    Name (_ADR, 0x02)  // _ADR: Address
                }

                Device (HSP3)
                {
                    Name (_ADR, 0x03)  // _ADR: Address
                }

                Device (HSP4)
                {
                    Name (_ADR, 0x04)  // _ADR: Address
                }

                Device (SSP1)
                {
                    Name (_ADR, 0x05)  // _ADR: Address
                }

                Device (SSP2)
                {
                    Name (_ADR, 0x06)  // _ADR: Address
                }

                Device (SSP3)
                {
                    Name (_ADR, 0x07)  // _ADR: Address
                }

                Device (SSP4)
                {
                    Name (_ADR, 0x08)  // _ADR: Address
                }
            }
        }

        Device (HDEF)
        {
            Name (_ADR, 0x001B0000)  // _ADR: Address
            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x0D, 
                0x04
            })
            OperationRegion (HDAR, PCI_Config, 0x4C, 0x10)
            Field (HDAR, WordAcc, NoLock, Preserve)
            {
                DCKA,   1, 
                Offset (0x01), 
                DCKM,   1, 
                    ,   6, 
                DCKS,   1, 
                Offset (0x08), 
                    ,   15, 
                PMES,   1
            }
        }

        Device (PCE1)
        {
            Name (_ADR, 0x001C0001)  // _ADR: Address
            OperationRegion (PXCS, PCI_Config, 0x40, 0xC0)
            Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
            {
                Offset (0x12), 
                    ,   13, 
                LASX,   1, 
                Offset (0x1A), 
                ABPX,   1, 
                    ,   2, 
                PDCX,   1, 
                    ,   2, 
                PDSX,   1, 
                Offset (0x1B), 
                LSCX,   1, 
                Offset (0x20), 
                Offset (0x22), 
                PSPX,   1, 
                Offset (0x98), 
                    ,   30, 
                HPEX,   1, 
                PMEX,   1, 
                    ,   30, 
                HPSX,   1, 
                PMSX,   1
            }

            Device (PXSX)
            {
                Name (_ADR, Zero)  // _ADR: Address
            }

            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x09, 
                0x04
            })
            Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
            {
                If (PICM)
                {
                    Return (AR05 ())
                }

                Return (PR05 ())
            }
        }

        Device (PCE2)
        {
            Name (_ADR, 0x001C0002)  // _ADR: Address
            OperationRegion (PXCS, PCI_Config, 0x40, 0xC0)
            Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
            {
                Offset (0x12), 
                    ,   13, 
                LASX,   1, 
                Offset (0x1A), 
                ABPX,   1, 
                    ,   2, 
                PDCX,   1, 
                    ,   2, 
                PDSX,   1, 
                Offset (0x1B), 
                LSCX,   1, 
                Offset (0x20), 
                Offset (0x22), 
                PSPX,   1, 
                Offset (0x98), 
                    ,   30, 
                HPEX,   1, 
                PMEX,   1, 
                    ,   30, 
                HPSX,   1, 
                PMSX,   1
            }

            Device (PXSX)
            {
                Name (_ADR, Zero)  // _ADR: Address
            }

            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x09, 
                0x04
            })
            Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
            {
                WLWK = Arg0
            }

            Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
            {
                If (PICM)
                {
                    Return (AR06 ())
                }

                Return (PR06 ())
            }
        }

        Device (PCE7)
        {
            Name (_ADR, 0x001C0007)  // _ADR: Address
            OperationRegion (PXCS, PCI_Config, 0x40, 0xC0)
            Field (PXCS, AnyAcc, NoLock, WriteAsZeros)
            {
                Offset (0x12), 
                    ,   13, 
                LASX,   1, 
                Offset (0x1A), 
                ABPX,   1, 
                    ,   2, 
                PDCX,   1, 
                    ,   2, 
                PDSX,   1, 
                Offset (0x1B), 
                LSCX,   1, 
                Offset (0x20), 
                Offset (0x22), 
                PSPX,   1, 
                Offset (0x98), 
                    ,   30, 
                HPEX,   1, 
                PMEX,   1, 
                    ,   30, 
                HPSX,   1, 
                PMSX,   1
            }

            Device (PXSX)
            {
                Name (_ADR, Zero)  // _ADR: Address
            }

            Method (_PRT, 0, NotSerialized)  // _PRT: PCI Routing Table
            {
                If (PICM)
                {
                    Return (AR0F) /* \_SB_.AR0F */
                }

                Return (PR0F) /* \_SB_.PR0F */
            }
        }

        Device (GLAN)
        {
            Name (_ADR, 0x00190000)  // _ADR: Address
            OperationRegion (LANF, PCI_Config, 0xCC, 0x04)
            Field (LANF, DWordAcc, NoLock, Preserve)
            {
                Offset (0x01), 
                PMEN,   1, 
                    ,   6, 
                PMES,   1
            }

            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x0D, 
                0x04
            })
            Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
            {
                If (Arg0)
                {
                    PMEN = Ones
                }
                Else
                {
                    PMEN = Zero
                }
            }
        }

        Device (SAT0)
        {
            Name (_ADR, 0x001F0002)  // _ADR: Address
        }

        Device (SAT1)
        {
            Name (_ADR, 0x001F0005)  // _ADR: Address
        }

        Device (SBUS)
        {
            Name (_ADR, 0x001F0003)  // _ADR: Address
        }

        Device (TMRP)
        {
            Name (_ADR, 0x001F0006)  // _ADR: Address
            OperationRegion (TRCS, PCI_Config, Zero, 0x50)
            Field (TRCS, DWordAcc, NoLock, Preserve)
            {
                Offset (0x02), 
                TRID,   16, 
                Offset (0x10), 
                SPTP,   1, 
                    ,   11, 
                TBAR,   20, 
                Offset (0x40), 
                SPEN,   1, 
                    ,   11, 
                TARB,   20
            }
        }
    }

    Mutex (MUTX, 0x00)
    Scope (\)
    {
        Name (PICM, Zero)
    }

    Method (_PIC, 1, NotSerialized)  // _PIC: Interrupt Model
    {
        GPIC = Arg0
        PICM = Arg0
    }

    Method (PNOT, 1, Serialized)
    {
        If ((TCNT > One))
        {
            If ((PDC0 & 0x08))
            {
                Notify (\_PR.CPU0, 0x80) // Performance Capability Change
                If ((PDC0 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU0, 0x81) // C-State Change
                }
            }

            If ((PDC1 & 0x08))
            {
                Notify (\_PR.CPU1, 0x80) // Performance Capability Change
                If ((PDC1 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU1, 0x81) // C-State Change
                }
            }

            If ((PDC2 & 0x08))
            {
                Notify (\_PR.CPU2, 0x80) // Performance Capability Change
                If ((PDC2 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU2, 0x81) // C-State Change
                }
            }

            If ((PDC3 & 0x08))
            {
                Notify (\_PR.CPU3, 0x80) // Performance Capability Change
                If ((PDC3 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU3, 0x81) // C-State Change
                }
            }

            If ((PDC4 & 0x08))
            {
                Notify (\_PR.CPU4, 0x80) // Performance Capability Change
                If ((PDC4 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU4, 0x81) // C-State Change
                }
            }

            If ((PDC5 & 0x08))
            {
                Notify (\_PR.CPU5, 0x80) // Performance Capability Change
                If ((PDC5 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU5, 0x81) // C-State Change
                }
            }

            If ((PDC6 & 0x08))
            {
                Notify (\_PR.CPU6, 0x80) // Performance Capability Change
                If ((PDC6 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU6, 0x81) // C-State Change
                }
            }

            If ((PDC7 & 0x08))
            {
                Notify (\_PR.CPU7, 0x80) // Performance Capability Change
                If ((PDC7 & 0x10))
                {
                    If (Arg0)
                    {
                        Sleep (0x64)
                    }

                    Notify (\_PR.CPU7, 0x81) // C-State Change
                }
            }
        }
        Else
        {
            Notify (\_PR.CPU0, 0x80) // Performance Capability Change
            If (Arg0)
            {
                Sleep (0x64)
            }

            Notify (\_PR.CPU0, 0x81) // C-State Change
        }
    }

    Scope (_SB.PCI0.LPCB)
    {
        Method (_INI, 0, NotSerialized)  // _INI: Initialize
        {
            If ((OSYS < 0x07DC))
            {
                RFCN (RFSW)
            }
            Else
            {
                RFCN (One)
            }

            AINI ()
            TINI ()
        }

        OperationRegion (LPC0, PCI_Config, 0x40, 0xC0)
        Scope (\)
        {
            Field (\_SB.PCI0.LPCB.LPC0, AnyAcc, NoLock, Preserve)
            {
                Offset (0x20), 
                PARC,   8, 
                PBRC,   8, 
                PCRC,   8, 
                PDRC,   8, 
                Offset (0x28), 
                PERC,   8, 
                PFRC,   8, 
                PGRC,   8, 
                PHRC,   8, 
                Offset (0x40), 
                IOD0,   8, 
                IOD1,   8, 
                Offset (0x60), 
                    ,   2, 
                CLKR,   1, 
                Offset (0x6C), 
                Offset (0x6D), 
                Offset (0x6E), 
                XUSB,   1, 
                Offset (0x78), 
                    ,   6, 
                BPIR,   2, 
                Offset (0xB0), 
                RAEN,   1, 
                    ,   13, 
                RCBA,   18
            }
        }

        OperationRegion (SIO, SystemIO, 0x2E, 0x02)
        OperationRegion (FJIO, SystemIO, 0xFD60, 0x15)
        Scope (\)
        {
            Field (\_SB.PCI0.LPCB.FJIO, ByteAcc, NoLock, Preserve)
            {
                Offset (0x10), 
                PMID,   8, 
                Offset (0x14), 
                PMDT,   8
            }
        }

        OperationRegion (PMIO, SystemIO, 0x0400, 0x80)
        OperationRegion (OGIO, SystemIO, 0x0500, 0x4C)
        Scope (\)
        {
            Field (\_SB.PCI0.LPCB.PMIO, ByteAcc, NoLock, Preserve)
            {
                Offset (0x10), 
                    ,   1, 
                FDUC,   3, 
                FOCT,   1, 
                Offset (0x22), 
                    ,   3, 
                BPST,   1, 
                    ,   9, 
                LVST,   1, 
                Offset (0x30), 
                    ,   14, 
                PRDE,   1, 
                Offset (0x34), 
                    ,   14, 
                PRDS,   1, 
                Offset (0x42), 
                    ,   1, 
                GPEC,   1, 
                Offset (0x64), 
                    ,   9, 
                SCIS,   1
            }

            Field (\_SB.PCI0.LPCB.PMIO, ByteAcc, NoLock, WriteAsZeros)
            {
                Offset (0x01), 
                PBST,   1
            }

            Field (\_SB.PCI0.LPCB.OGIO, ByteAcc, NoLock, Preserve)
            {
                Offset (0x0C), 
                    ,   13, 
                LLVL,   1, 
                CPPE,   1, 
                Offset (0x0E), 
                    ,   4, 
                SMDP,   1, 
                Offset (0x2C), 
                    ,   13, 
                LPOL,   1
            }
        }

        Scope (\)
        {
            OperationRegion (SPRT, SystemIO, 0xB2, 0x02)
            Field (SPRT, ByteAcc, Lock, Preserve)
            {
                SSMP,   8
            }

            OperationRegion (IO_T, SystemIO, 0x1000, 0x10)
            Field (IO_T, ByteAcc, NoLock, Preserve)
            {
                TRPI,   16, 
                Offset (0x04), 
                Offset (0x06), 
                Offset (0x08), 
                TRP0,   8, 
                Offset (0x0A), 
                Offset (0x0B), 
                Offset (0x0C), 
                Offset (0x0D), 
                Offset (0x0E), 
                Offset (0x0F), 
                Offset (0x10)
            }

            OperationRegion (IO_D, SystemIO, 0x0810, 0x04)
            Field (IO_D, ByteAcc, NoLock, Preserve)
            {
                TRPD,   8
            }

            OperationRegion (IO_E, SystemIO, 0x0900, 0x04)
            Field (IO_E, ByteAcc, NoLock, Preserve)
            {
                TRPE,   8
            }

            OperationRegion (IO_H, SystemIO, 0x1000, 0x04)
            Field (IO_H, ByteAcc, NoLock, Preserve)
            {
                TRPH,   8
            }

            OperationRegion (RCRB, SystemMemory, SRCB, 0x4000)
            Field (RCRB, DWordAcc, Lock, Preserve)
            {
                Offset (0x1000), 
                Offset (0x1E80), 
                IT0E,   1, 
                    ,   1, 
                IT0A,   14, 
                    ,   2, 
                IT0M,   6, 
                Offset (0x1E88), 
                IT1E,   1, 
                    ,   1, 
                IT1A,   14, 
                    ,   2, 
                IT1M,   6, 
                Offset (0x1E90), 
                IT2E,   1, 
                    ,   1, 
                IT2A,   14, 
                    ,   2, 
                IT2M,   6, 
                Offset (0x1E98), 
                IT3E,   1, 
                    ,   1, 
                IT3A,   14, 
                    ,   2, 
                IT3M,   6, 
                Offset (0x3000), 
                Offset (0x3404), 
                HPAS,   2, 
                    ,   5, 
                HPAE,   1, 
                Offset (0x3418), 
                    ,   1, 
                    ,   1, 
                SATD,   1, 
                SMBD,   1, 
                HDAD,   1, 
                Offset (0x341A), 
                RP1D,   1, 
                RP2D,   1, 
                RP3D,   1, 
                RP4D,   1, 
                RP5D,   1, 
                RP6D,   1, 
                RP7D,   1, 
                RP8D,   1, 
                TTDR,   1
            }

            OperationRegion (IO80, SystemIO, 0x80, 0x02)
            Field (IO80, WordAcc, NoLock, Preserve)
            {
                PO80,   16
            }
        }

        Scope (\)
        {
            Name (TCDT, 0x69)
            Name (TCUT, 0x64)
            Name (THCF, Zero)
            Name (GXLP, Zero)
        }

        Method (TINI, 0, NotSerialized)
        {
            If (TCOV)
            {
                TCUT = CUOV /* \CUOV */
                TCDT = CDOV /* \CDOV */
            }
        }

        Method (TCTR, 0, NotSerialized)
        {
            If (CondRefOf (\_PR.CPU0._PPC, Local0))
            {
                If ((ASTT && !ACPW))
                {
                    TMIN ()
                }
                Else
                {
                    ASTT = Zero
                    If ((!LWMD && !TALM))
                    {
                        If ((PDAT >= TCDT))
                        {
                            TDWN ()
                            THCF = One
                        }
                        ElseIf (THCF)
                        {
                            If ((PDAT <= TCUT))
                            {
                                TUPC ()
                            }
                        }
                        Else
                        {
                            TMAX ()
                        }
                    }
                    ElseIf ((LWMD && TALM))
                    {
                        TMIN ()
                    }
                    Else
                    {
                        TDWN ()
                    }

                    If ((\_PR.CPU0._PPC == RPPC))
                    {
                        THCF = Zero
                        If (((\_PR.CPU0._PPC == PSTM) && (PDAT > TCUT))){}
                        Else
                        {
                            GXNM ()
                        }
                    }
                }
            }
        }

        Method (GXLW, 0, NotSerialized)
        {
            If (!GXLP)
            {
                ^^^FEXT.FUNC (0x1006, 0x20, 0x800000E2, Zero)
                GXLP = One
            }
        }

        Method (GXNM, 0, NotSerialized)
        {
            If (GXLP)
            {
                ^^^FEXT.FUNC (0x1006, 0x20, 0xE2, Zero)
                GXLP = Zero
            }
        }

        Method (TMIN, 0, NotSerialized)
        {
            If ((PSTM != \_PR.CPU0._PPC))
            {
                \_PR.CPU0._PPC = PSTM /* External reference */
                PPCC ()
            }

            GXLW ()
        }

        Method (TMAX, 0, NotSerialized)
        {
            If ((RPPC != \_PR.CPU0._PPC))
            {
                \_PR.CPU0._PPC = RPPC /* \RPPC */
                PPCC ()
            }
        }

        Method (TDWN, 0, NotSerialized)
        {
            If ((\_PR.CPU0._PPC == PSTM))
            {
                GXLW ()
            }

            If ((\_PR.CPU0._PPC < PSTM))
            {
                \_PR.CPU0._PPC++
                If ((\_PR.CPU0._PPC < PSTM))
                {
                    \_PR.CPU0._PPC++
                }

                PPCC ()
                GXLW ()
            }
        }

        Method (TUPC, 0, NotSerialized)
        {
            If ((\_PR.CPU0._PPC > RPPC))
            {
                \_PR.CPU0._PPC--
                If ((\_PR.CPU0._PPC > RPPC))
                {
                    \_PR.CPU0._PPC--
                }

                PPCC ()
            }
        }

        Method (TPTS, 0, NotSerialized)
        {
            If (CondRefOf (\_PR.CPU0._PPC, Local0))
            {
                \_PR.CPU0._PPC = Zero
                PPCC ()
                THCF = Zero
            }

            GXLP = Zero
        }

        Method (TWAK, 1, NotSerialized)
        {
            If (ASTT)
            {
                TMIN ()
            }
            ElseIf (CondRefOf (\_PR.CPU0._PPC, Local0))
            {
                If ((PDAT >= TCDT))
                {
                    TDWN ()
                    THCF = One
                }
            }
        }

        Method (PPCC, 0, NotSerialized)
        {
            If ((PDC0 & 0x08))
            {
                Notify (\_PR.CPU0, 0x80) // Performance Capability Change
            }

            If ((PDC1 & 0x08))
            {
                Notify (\_PR.CPU1, 0x80) // Performance Capability Change
            }

            If ((PDC2 & 0x08))
            {
                Notify (\_PR.CPU2, 0x80) // Performance Capability Change
            }

            If ((PDC3 & 0x08))
            {
                Notify (\_PR.CPU3, 0x80) // Performance Capability Change
            }

            If ((PDC4 & 0x08))
            {
                Notify (\_PR.CPU4, 0x80) // Performance Capability Change
            }

            If ((PDC5 & 0x08))
            {
                Notify (\_PR.CPU5, 0x80) // Performance Capability Change
            }

            If ((PDC6 & 0x08))
            {
                Notify (\_PR.CPU6, 0x80) // Performance Capability Change
            }

            If ((PDC7 & 0x08))
            {
                Notify (\_PR.CPU7, 0x80) // Performance Capability Change
            }
        }

        Name (RGSI, 0x19)
        Device (FJEX)
        {
            Name (_HID, "FUJ02B1")  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Method (RBLL, 0, NotSerialized)
            {
                Return (BLLM) /* \BLLM */
            }

            Scope (\)
            {
                Name (LBLL, Zero)
                Name (LLCD, Ones)
            }

            Method (GBLL, 0, NotSerialized)
            {
                Local2 = LBLL /* \LBLL */
                Local1 = LCDL /* \LCDL */
                If ((LLCD != Local1))
                {
                    LLCD = Local1
                    Name (BBCT, Buffer (BLLM){})
                    BBCT = BLLT /* \BLLT */
                    Local0 = BLLM /* \BLLM */
                    While (Local0)
                    {
                        Local0--
                        If ((GBUF (BBCT, Local0) == Local1))
                        {
                            Local2 = Local0
                            LBLL = Local0
                            Local0 = Zero
                        }
                    }
                }

                If ((AHKF & One))
                {
                    AHKF ^= One
                    Local2 |= 0x80000000
                }

                Return (Local2)
            }

            Method (GBLS, 0, NotSerialized)
            {
                Local2 = LBLL /* \LBLL */
                Local1 = LCDL /* \LCDL */
                If ((LLCD != Local1))
                {
                    LLCD = Local1
                    Name (BBCT, Buffer (BLLM){})
                    BBCT = BLLT /* \BLLT */
                    Local0 = BLLM /* \BLLM */
                    While (Local0)
                    {
                        Local0--
                        If ((GBUF (BBCT, Local0) == Local1))
                        {
                            Local2 = Local0
                            LBLL = Local0
                            Local0 = Zero
                        }
                    }
                }

                If ((AHKF & One))
                {
                    Local2 |= 0x80000000
                }

                Return (Local2)
            }

            Method (SBLL, 1, NotSerialized)
            {
                If ((Arg0 < BLLM))
                {
                    Name (BBCT, Buffer (BLLM){})
                    BBCT = BLLT /* \BLLT */
                    CreateByteField (BBCT, Arg0, BLL0)
                    LCDL = BLL0 /* \_SB_.PCI0.LPCB.FJEX.SBLL.BLL0 */
                    ^^^GFX0.AINT (One, (0xFF - BLL0))
                    If ((OSYS < 0x07D6))
                    {
                        Local1 = 0x02000000
                        Local1 |= Arg0
                        FSMI (0x8B, Local1, Zero)
                    }
                }
            }

            Method (SBL3, 2, NotSerialized)
            {
                Name (BBCT, Buffer (BLLM){})
                BBCT = BLLT /* \BLLT */
                ^^^GFX0.AINT (One, LERP (Arg0, BBCT, Arg1))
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
                Return (BLL0) /* \_SB_.PCI0.LPCB.FJEX.GBUF.BLL0 */
            }

            Method (GMOU, 0, NotSerialized)
            {
                Local1 = 0x02
                Local0 = FSMI (0x8A, Local1, Zero)
                If ((AHKF & 0x08))
                {
                    AHKF ^= 0x08
                    Local0 |= 0x80000000
                }

                Return (Local0)
            }

            Method (SMOU, 1, NotSerialized)
            {
                If ((Arg0 <= One))
                {
                    Local0 = Arg0
                    FSMI (0x8A, Local0, Zero)
                }
            }

            Method (GHKS, 0, NotSerialized)
            {
                Return (AHKF) /* \AHKF */
            }

            Method (GSIF, 0, NotSerialized)
            {
                If (IMTF)
                {
                    RGSI |= 0x08
                }
                Else
                {
                    RGSI &= 0xFFFFFFF7
                }

                Return (RGSI) /* \_SB_.PCI0.LPCB.RGSI */
            }
        }

        Method (RFCN, 1, NotSerialized)
        {
            WLCN (Arg0)
            UWCN (Arg0)
            UMCN (Arg0)
            BLCN (Arg0)
            WICN = Arg0
        }

        Method (WLCN, 1, NotSerialized)
        {
            If (WLEN)
            {
                If ((((MC0D == One) || (MC0D == 0x06)) || (MC0D == 0x09)))
                {
                    MC0R = Arg0
                }
            }
        }

        Method (UWCN, 1, NotSerialized)
        {
            If (UWEN)
            {
                If ((MC0D == 0x05))
                {
                    MC0R = Arg0
                }
            }
        }

        Method (UMCN, 1, NotSerialized)
        {
            If (UMEN)
            {
                If ((MC0D == 0x02))
                {
                    MC0R = Arg0
                }
            }
        }

        Method (BLCN, 1, NotSerialized)
        {
            If (BLEN)
            {
                If (!(DPCS & BTCI))
                {
                    BLON = Arg0
                }
            }
        }

        OperationRegion (FJI2, SystemIO, 0xFD60, 0x17)
        Scope (\)
        {
            Field (\_SB.PCI0.LPCB.FJI2, ByteAcc, NoLock, Preserve)
            {
                Offset (0x12), 
                PMDR,   8, 
                Offset (0x16), 
                PMCR,   8
            }
        }

        Device (EC)
        {
            Name (_HID, EisaId ("PNP0C09") /* Embedded Controller Device */)  // _HID: Hardware ID
            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IO (Decode16,
                    0x0062,             // Range Minimum
                    0x0062,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0066,             // Range Minimum
                    0x0066,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
            })
            Name (_GPE, 0x17)  // _GPE: General Purpose Events
            Scope (\)
            {
                Name (ECOK, Zero)
            }

            Method (_REG, 2, NotSerialized)  // _REG: Region Availability
            {
                If ((Arg0 == 0x03))
                {
                    ECOK = Arg1
                }
            }

            OperationRegion (SMB, EmbeddedControl, Zero, 0xFF)
            Scope (\)
            {
                Field (\_SB.PCI0.LPCB.EC.SMB, ByteAcc, Lock, Preserve)
                {
                    Offset (0x04), 
                    ECCM,   8, 
                    ECD1,   8, 
                    ECD2,   8, 
                    ECD3,   8, 
                    Offset (0xE0), 
                    ECBM,   8, 
                    ECB1,   8, 
                    ECB2,   8, 
                    ECB3,   8, 
                    ECB4,   8, 
                    ECB5,   8, 
                    ECB6,   8, 
                    ECB7,   8, 
                    ECB8,   8, 
                    ECB9,   8, 
                    ECBA,   8, 
                    ECBB,   8, 
                    Offset (0xF8), 
                    ECGM,   8, 
                    ECG1,   8, 
                    ECG2,   8, 
                    ECG3,   8
                }
            }
        }

        Scope (\)
        {
            IndexField (PMID, PMDT, ByteAcc, NoLock, Preserve)
            {
                Offset (0xA0), 
                UPPR,   1, 
                ERRO,   1, 
                PASS,   1, 
                PSOK,   1, 
                PSNG,   1, 
                TOUT,   1, 
                SIRN,   1, 
                STSC,   1, 
                OVFL,   1, 
                LWMD,   1, 
                TALM,   1, 
                EMGC,   1, 
                OCNT,   4, 
                TDTC,   1, 
                    ,   4, 
                AERR,   1, 
                PERR,   1, 
                ABSY,   1, 
                PWBS,   1, 
                Offset (0xA4), 
                PDAT,   8, 
                Offset (0xAA), 
                AMBL,   8, 
                AMBH,   8, 
                Offset (0xC0), 
                    ,   7, 
                ACPW,   1, 
                B1P,    1, 
                B2P,    1, 
                B1C,    1, 
                B2C,    1, 
                B1ER,   1, 
                B2ER,   1, 
                PKSH,   1, 
                CMB,    1, 
                B1CP,   8, 
                B2CP,   8, 
                BAVG,   8, 
                B1VH,   8, 
                B1VL,   8, 
                B2VH,   8, 
                B2VL,   8, 
                B1TM,   8, 
                B2TM,   8, 
                B1CH,   8, 
                B1CL,   8, 
                B2CH,   8, 
                B2CL,   8, 
                BTMH,   8, 
                BTML,   8, 
                B1LH,   8, 
                B1LL,   8, 
                B2LH,   8, 
                B2LL,   8, 
                B1ID,   4, 
                B1NO,   4, 
                B2ID,   4, 
                B2NO,   4, 
                B1DV,   8, 
                B2DV,   8, 
                B1DH,   8, 
                B1DL,   8, 
                B2DH,   8, 
                B2DL,   8, 
                TBSI,   8, 
                TBSH,   8, 
                TBSL,   8, 
                BHDD,   1, 
                BOPT,   1, 
                    ,   5, 
                WICN,   1, 
                Offset (0xE8), 
                TBCM,   8, 
                TBMD,   8, 
                TBIN,   8, 
                DCOL,   7, 
                S3EN,   1, 
                    ,   1, 
                DKEV,   1, 
                    ,   1, 
                DKDR,   1
            }

            IndexField (PMID, PMDT, ByteAcc, NoLock, Preserve)
            {
                Offset (0xA2), 
                TCST,   8
            }
        }

        Method (AINI, 0, NotSerialized)
        {
            BPRO ()
            If (SIS9)
            {
                ECCI |= One
            }

            If ((TBPC || (OSYS >= 0x07D6)))
            {
                If (AS34)
                {
                    S3EN = One
                }

                If ((DCLW == 0x7F))
                {
                    DCOL = 0x0A
                }
                Else
                {
                    DCOL = DCLW /* \DCLW */
                }
            }
        }

        Device (DMAC)
        {
            Name (_HID, EisaId ("PNP0200") /* PC-class DMA Controller */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IO (Decode16,
                    0x0000,             // Range Minimum
                    0x0000,             // Range Maximum
                    0x01,               // Alignment
                    0x20,               // Length
                    )
                IO (Decode16,
                    0x0081,             // Range Minimum
                    0x0081,             // Range Maximum
                    0x01,               // Alignment
                    0x11,               // Length
                    )
                IO (Decode16,
                    0x0093,             // Range Minimum
                    0x0093,             // Range Maximum
                    0x01,               // Alignment
                    0x0D,               // Length
                    )
                IO (Decode16,
                    0x00C0,             // Range Minimum
                    0x00C0,             // Range Maximum
                    0x01,               // Alignment
                    0x20,               // Length
                    )
                DMA (Compatibility, NotBusMaster, Transfer8_16, )
                    {4}
            })
        }

        Device (KBC)
        {
            Name (R101, 0x0303D041)
            Name (R106, 0x2003D041)
            Name (F300, 0x0003AA1A)
            Name (F309, 0x0903AA1A)
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                If (SIDF)
                {
                    If ((OSYS >= 0x07DC))
                    {
                        Return (F300) /* \_SB_.PCI0.LPCB.KBC_.F300 */
                    }
                    Else
                    {
                        Return (R101) /* \_SB_.PCI0.LPCB.KBC_.R101 */
                    }
                }
                ElseIf ((OSYS >= 0x07DC))
                {
                    Return (F309) /* \_SB_.PCI0.LPCB.KBC_.F309 */
                }
                Else
                {
                    Return (R106) /* \_SB_.PCI0.LPCB.KBC_.R106 */
                }
            }

            Method (_CID, 0, NotSerialized)  // _CID: Compatible ID
            {
                If (SIDF)
                {
                    Return (R101) /* \_SB_.PCI0.LPCB.KBC_.R101 */
                }
                Else
                {
                    Return (R106) /* \_SB_.PCI0.LPCB.KBC_.R106 */
                }
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IO (Decode16,
                    0x0060,             // Range Minimum
                    0x0060,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IO (Decode16,
                    0x0064,             // Range Minimum
                    0x0064,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IRQNoFlags ()
                    {1}
            })
        }

        Device (MATH)
        {
            Name (_HID, EisaId ("PNP0C04") /* x87-compatible Floating Point Processing Unit */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IO (Decode16,
                    0x00F0,             // Range Minimum
                    0x00F0,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IRQNoFlags ()
                    {13}
            })
        }

        Device (PIC)
        {
            Name (_HID, EisaId ("PNP0000") /* 8259-compatible Programmable Interrupt Controller */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IO (Decode16,
                    0x0020,             // Range Minimum
                    0x0020,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0024,             // Range Minimum
                    0x0024,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0028,             // Range Minimum
                    0x0028,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x002C,             // Range Minimum
                    0x002C,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0030,             // Range Minimum
                    0x0030,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0034,             // Range Minimum
                    0x0034,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x0038,             // Range Minimum
                    0x0038,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x003C,             // Range Minimum
                    0x003C,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00A0,             // Range Minimum
                    0x00A0,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00A4,             // Range Minimum
                    0x00A4,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00A8,             // Range Minimum
                    0x00A8,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00AC,             // Range Minimum
                    0x00AC,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B0,             // Range Minimum
                    0x00B0,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B4,             // Range Minimum
                    0x00B4,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00B8,             // Range Minimum
                    0x00B8,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x00BC,             // Range Minimum
                    0x00BC,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IO (Decode16,
                    0x04D0,             // Range Minimum
                    0x04D0,             // Range Maximum
                    0x01,               // Alignment
                    0x02,               // Length
                    )
                IRQNoFlags ()
                    {2}
            })
        }

        Device (PS2M)
        {
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                If ((OSYS >= 0x07DC))
                {
                    Return (0x081F2E4F)
                }
                Else
                {
                    Return (0x081F2E4F)
                }
            }

            Method (_CID, 0, NotSerialized)  // _CID: Compatible ID
            {
                If ((OSYS >= 0x07DC))
                {
                    Return (0x130FD041)
                }
                Else
                {
                    Return (0x130FD041)
                }
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IRQNoFlags ()
                    {12}
            })
        }

        Device (RTC)
        {
            Name (_HID, EisaId ("PNP0B00") /* AT Real-Time Clock */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (BUF0, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0070,             // Range Minimum
                    0x0070,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    )
                IRQNoFlags ()
                    {8}
            })
            Name (BUF1, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0070,             // Range Minimum
                    0x0070,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    )
            })
            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                If ((OSYS >= 0x07D1))
                {
                    If (HPAE)
                    {
                        Return (BUF1) /* \_SB_.PCI0.LPCB.RTC_.BUF1 */
                    }
                    Else
                    {
                        Return (BUF0) /* \_SB_.PCI0.LPCB.RTC_.BUF0 */
                    }
                }
                Else
                {
                    Return (BUF0) /* \_SB_.PCI0.LPCB.RTC_.BUF0 */
                }
            }
        }

        Device (SPKR)
        {
            Name (_HID, EisaId ("PNP0800") /* Microsoft Sound System Compatible Device */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                IO (Decode16,
                    0x0061,             // Range Minimum
                    0x0061,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
            })
        }

        Device (TIME)
        {
            Name (_HID, EisaId ("PNP0100") /* PC-class System Timer */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Name (BUF0, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0040,             // Range Minimum
                    0x0040,             // Range Maximum
                    0x01,               // Alignment
                    0x04,               // Length
                    )
                IO (Decode16,
                    0x0050,             // Range Minimum
                    0x0050,             // Range Maximum
                    0x10,               // Alignment
                    0x04,               // Length
                    )
                IRQNoFlags ()
                    {0}
            })
            Name (BUF1, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0040,             // Range Minimum
                    0x0040,             // Range Maximum
                    0x01,               // Alignment
                    0x04,               // Length
                    )
                IO (Decode16,
                    0x0050,             // Range Minimum
                    0x0050,             // Range Maximum
                    0x10,               // Alignment
                    0x04,               // Length
                    )
            })
            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                If ((OSYS >= 0x07D1))
                {
                    If (HPAE)
                    {
                        Return (BUF1) /* \_SB_.PCI0.LPCB.TIME.BUF1 */
                    }
                    Else
                    {
                        Return (BUF0) /* \_SB_.PCI0.LPCB.TIME.BUF0 */
                    }
                }
                Else
                {
                    Return (BUF0) /* \_SB_.PCI0.LPCB.TIME.BUF0 */
                }
            }
        }

        Device (HPET)
        {
            Name (_HID, EisaId ("PNP0103") /* HPET System Timer */)  // _HID: Hardware ID
            Name (_CID, EisaId ("PNP0C01") /* System Board */)  // _CID: Compatible ID
            Name (BUF0, ResourceTemplate ()
            {
                IRQNoFlags ()
                    {0}
                IRQNoFlags ()
                    {8}
                Memory32Fixed (ReadOnly,
                    0xFED00000,         // Address Base
                    0x00000400,         // Address Length
                    _Y1F)
            })
            Name (BUF1, Buffer (0x02)
            {
                 0x79, 0x00                                       // y.
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((OSYS >= 0x07D1))
                {
                    If (HPAE)
                    {
                        Return (0x0F)
                    }
                }
                ElseIf (HPAE)
                {
                    Return (0x0B)
                }

                Return (Zero)
            }

            Method (_CRS, 0, Serialized)  // _CRS: Current Resource Settings
            {
                If (HPAE)
                {
                    CreateDWordField (BUF0, \_SB.PCI0.LPCB.HPET._Y1F._BAS, HPT0)  // _BAS: Base Address
                    If ((HPAS == One))
                    {
                        HPT0 = 0xFED01000
                    }

                    If ((HPAS == 0x02))
                    {
                        HPT0 = 0xFED02000
                    }

                    If ((HPAS == 0x03))
                    {
                        HPT0 = 0xFED03000
                    }

                    Return (BUF0) /* \_SB_.PCI0.LPCB.HPET.BUF0 */
                }
                Else
                {
                    Return (BUF1) /* \_SB_.PCI0.LPCB.HPET.BUF1 */
                }
            }
        }

        Scope (\_SB.PCI0.LPCB)
        {
            OperationRegion (LIOD, PCI_Config, 0x80, 0x14)
        }

        Field (LIOD, AnyAcc, NoLock, Preserve)
        {
            CADR,   3, 
                ,   1, 
            CBDR,   3, 
            Offset (0x01), 
            LPDR,   2, 
                ,   2, 
            FDDR,   1, 
            Offset (0x02), 
            CALE,   1, 
            CBLE,   1, 
            LPLE,   1, 
            FDLE,   1, 
            Offset (0x0C), 
            GD3E,   1, 
                ,   3, 
            GD3B,   12
        }

        Name (TCOM, Package (0x08)
        {
            0x03F8, 
            0x02F8, 
            0x0220, 
            0x0228, 
            0x0238, 
            0x02E8, 
            0x0338, 
            0x03E8
        })
        Name (TLPT, Package (0x03)
        {
            0x0378, 
            0x0278, 
            0x03BC
        })
        Name (TFDD, Package (0x02)
        {
            0x03F0, 
            0x0370
        })
        Method (DENA, 3, Serialized)
        {
            If ((Arg0 == Zero))
            {
                Local0 = Match (TCOM, MEQ, Arg1, MTR, Zero, Zero)
                If ((Local0 != Ones))
                {
                    CADR = Local0
                    CALE = One
                }
            }
            ElseIf (((Arg0 == One) || (Arg0 == 0x02)))
            {
                Local0 = Match (TCOM, MEQ, Arg1, MTR, Zero, Zero)
                If ((Local0 != Ones))
                {
                    CBDR = Local0
                    CBLE = One
                }
            }
            ElseIf ((Arg0 == 0x03))
            {
                Local0 = Match (TCOM, MEQ, Arg1, MTR, Zero, Zero)
                If ((Local0 != Ones))
                {
                    CBDR = Local0
                    CBLE = One
                    GD3B = (Arg2 >> 0x04)
                    GD3E = One
                }
            }
            ElseIf (((Arg0 == 0x04) || (Arg0 == 0x05)))
            {
                Local0 = Match (TLPT, MEQ, Arg1, MTR, Zero, Zero)
                If ((Local0 != Ones))
                {
                    LPDR = Local0
                    LPLE = One
                }
            }
            ElseIf ((Arg0 == 0x07))
            {
                Local0 = Match (TFDD, MEQ, Arg1, MTR, Zero, Zero)
                If ((Local0 != Ones))
                {
                    FDDR = Local0
                    FDLE = One
                }
            }
        }

        Method (DDIS, 1, Serialized)
        {
            If ((Arg0 == Zero))
            {
                CALE = Zero
            }
            ElseIf (((Arg0 == One) || (Arg0 == 0x02)))
            {
                CBLE = Zero
            }
            ElseIf ((Arg0 == 0x03))
            {
                CBLE = Zero
                GD3E = Zero
            }
            ElseIf (((Arg0 == 0x04) || (Arg0 == 0x05)))
            {
                LPLE = Zero
            }
            ElseIf ((Arg0 == 0x07))
            {
                FDLE = Zero
            }
        }

        Field (SIO, ByteAcc, NoLock, Preserve)
        {
            SIID,   8, 
            SIDT,   8
        }

        IndexField (SIID, SIDT, ByteAcc, NoLock, Preserve)
        {
                ,   3, 
            FDCP,   1, 
            Offset (0x01), 
                ,   2, 
            PPP,    1, 
            PPM,    1, 
            Offset (0x02), 
                ,   3, 
            U1P,    1, 
                ,   3, 
            U2P,    1, 
            Offset (0x04), 
            PPEM,   2, 
            Offset (0x0C), 
            U2MD,   6, 
            Offset (0x20), 
            FDA,    8, 
                ,   2, 
            ETOS,   1, 
            Offset (0x23), 
            PPA,    8, 
            U1A,    8, 
            U2A,    8, 
            PPD,    4, 
            FDD,    4, 
            PPI,    4, 
            FDI,    4, 
            U2I,    4, 
            U1I,    4, 
            Offset (0x2B), 
            IRA,    8, 
            IRD,    4
        }

        Mutex (MTXS, 0x00)
        Method (ENTR, 0, NotSerialized)
        {
            Acquire (MTXS, 0xFFFF)
            SIID = 0x55
        }

        Method (EXIT, 0, NotSerialized)
        {
            SIID = 0xAA
            Release (MTXS)
        }

        Method (SETR, 5, NotSerialized)
        {
            ENTR ()
            If (Arg3)
            {
                Local0 = (FindSetRightBit (Arg3) - One)
            }
            Else
            {
                Local0 = Zero
            }

            If (Arg4)
            {
                Local1 = (FindSetRightBit (Arg4) - One)
            }
            Else
            {
                Local1 = 0x0F
            }

            If ((Arg0 == Zero))
            {
                U1A = (Arg1 >> 0x02)
                U1I = Local0
            }
            ElseIf ((Arg0 == One))
            {
                U2A = (Arg1 >> 0x02)
                U2I = Local0
            }
            ElseIf ((Arg0 == 0x02))
            {
                U2A = (Arg1 >> 0x02)
                U2I = Local0
            }
            ElseIf ((Arg0 == 0x03))
            {
                U2A = (Arg1 >> 0x02)
                IRA = (Arg2 >> 0x03)
                U2I = Local0
                IRD = Local1
            }
            ElseIf ((Arg0 == 0x04))
            {
                PPA = (Arg1 >> 0x02)
                PPI = Local0
            }
            ElseIf ((Arg0 == 0x05))
            {
                PPA = (Arg1 >> 0x02)
                PPI = Local0
                PPD = Local1
            }
            ElseIf ((Arg0 == 0x07))
            {
                FDA = (Arg1 >> 0x02)
                FDI = Local0
                FDD = Local1
            }

            EXIT ()
            If (Arg1)
            {
                If (CondRefOf (DENA, Local0))
                {
                    DENA (Arg0, Arg1, Arg2)
                }

                SETM (Arg0)
            }
            ElseIf (CondRefOf (DDIS, Local0))
            {
                DDIS (Arg0)
            }
        }

        Method (GETR, 5, NotSerialized)
        {
            ENTR ()
            Local0 = Zero
            Local1 = 0x0F
            If ((Arg0 == Zero))
            {
                Arg1 = (U1A << 0x02)
                Local0 = U1I /* \_SB_.PCI0.LPCB.U1I_ */
            }
            ElseIf ((Arg0 == One))
            {
                Arg1 = (U2A << 0x02)
                Local0 = U2I /* \_SB_.PCI0.LPCB.U2I_ */
            }
            ElseIf ((Arg0 == 0x02))
            {
                Arg1 = (U2A << 0x02)
                Local0 = U2I /* \_SB_.PCI0.LPCB.U2I_ */
            }
            ElseIf ((Arg0 == 0x03))
            {
                Arg1 = (U2A << 0x02)
                Arg2 = (IRA << 0x03)
                Local0 = U2I /* \_SB_.PCI0.LPCB.U2I_ */
                Local1 = IRD /* \_SB_.PCI0.LPCB.IRD_ */
            }
            ElseIf ((Arg0 == 0x04))
            {
                Arg1 = (PPA << 0x02)
                Local0 = PPI /* \_SB_.PCI0.LPCB.PPI_ */
            }
            ElseIf ((Arg0 == 0x05))
            {
                Arg1 = (PPA << 0x02)
                Local0 = PPI /* \_SB_.PCI0.LPCB.PPI_ */
                Local1 = PPD /* \_SB_.PCI0.LPCB.PPD_ */
            }
            ElseIf ((Arg0 == 0x07))
            {
                Arg1 = (FDA << 0x02)
                Local0 = FDI /* \_SB_.PCI0.LPCB.FDI_ */
                Local1 = FDD /* \_SB_.PCI0.LPCB.FDD_ */
            }

            If (Local0)
            {
                Arg3 = (One << Local0)
            }
            Else
            {
                Arg3 = Zero
            }

            If ((Local1 != 0x0F))
            {
                Arg4 = (One << Local1)
            }
            Else
            {
                Arg4 = Zero
            }

            EXIT ()
        }

        Method (SETM, 1, NotSerialized)
        {
            ENTR ()
            If ((Arg0 == Zero))
            {
                U1P = One
            }
            ElseIf ((Arg0 == One))
            {
                U2MD = 0x06
                U2P = One
            }
            ElseIf ((Arg0 == 0x02))
            {
                U2MD = 0x0E
                U2P = One
            }
            ElseIf ((Arg0 == 0x03))
            {
                U2MD = 0x0E
                U2P = One
            }
            ElseIf ((Arg0 == 0x04))
            {
                If ((PPF == One))
                {
                    PPM = One
                }
                Else
                {
                    PPM = Zero
                    PPEM = Zero
                }

                PPP = One
            }
            ElseIf ((Arg0 == 0x05))
            {
                PPM = Zero
                PPEM = 0x02
                PPP = One
            }

            EXIT ()
        }

        Method (SETP, 2, NotSerialized)
        {
            ENTR ()
            If ((Arg0 == Zero))
            {
                U1P = Arg1
            }
            ElseIf ((Arg0 == One))
            {
                U2P = Arg1
            }
            ElseIf ((Arg0 == 0x02))
            {
                U2P = Arg1
            }
            ElseIf ((Arg0 == 0x03))
            {
                U2P = Arg1
            }
            ElseIf ((Arg0 == 0x04))
            {
                PPP = Arg1
            }
            ElseIf ((Arg0 == 0x05))
            {
                PPP = Arg1
            }

            EXIT ()
        }

        Method (GETP, 1, NotSerialized)
        {
            Local0 = Zero
            ENTR ()
            If ((Arg0 == Zero))
            {
                Local0 = U1P /* \_SB_.PCI0.LPCB.U1P_ */
            }
            ElseIf ((Arg0 == One))
            {
                Local0 = U2P /* \_SB_.PCI0.LPCB.U2P_ */
            }
            ElseIf ((Arg0 == 0x02))
            {
                Local0 = U2P /* \_SB_.PCI0.LPCB.U2P_ */
            }
            ElseIf ((Arg0 == 0x03))
            {
                Local0 = U2P /* \_SB_.PCI0.LPCB.U2P_ */
            }
            ElseIf ((Arg0 == 0x04))
            {
                Local0 = PPP /* \_SB_.PCI0.LPCB.PPP_ */
            }
            ElseIf ((Arg0 == 0x05))
            {
                Local0 = PPP /* \_SB_.PCI0.LPCB.PPP_ */
            }

            EXIT ()
            Return (Local0)
        }

        Method (CHKM, 1, NotSerialized)
        {
            ENTR ()
            Local0 = SIID /* \_SB_.PCI0.LPCB.SIID */
            EXIT ()
            If ((Local0 == 0xFF))
            {
                Return (Zero)
            }

            If ((Arg0 == Zero))
            {
                If (SPAF)
                {
                    Return (One)
                }
            }
            ElseIf ((Arg0 == One))
            {
                If ((SPBF == 0x03))
                {
                    Return (One)
                }
            }
            ElseIf ((Arg0 == 0x02))
            {
                If ((SPBF == One))
                {
                    Return (One)
                }
            }
            ElseIf ((Arg0 == 0x03))
            {
                If ((SPBF == 0x02))
                {
                    Return (One)
                }
            }
            ElseIf ((Arg0 == 0x04))
            {
                If (((PPF == One) || (PPF == 0x02)))
                {
                    Return (One)
                }
            }
            ElseIf ((Arg0 == 0x05))
            {
                If ((PPF == 0x03))
                {
                    Return (One)
                }
            }
            ElseIf ((Arg0 == 0x07))
            {
                If (FDCF)
                {
                    Return (One)
                }
            }

            Return (Zero)
        }

        Device (UAR1)
        {
            Name (_HID, EisaId ("PNP0501") /* 16550A-compatible COM Serial Port */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Name (RSRC, ResourceTemplate ()
            {
                IO (Decode16,
                    0x03F8,             // Range Minimum
                    0x03F8,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    _Y20)
                IRQNoFlags (_Y21)
                    {4}
            })
            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                StartDependentFn (0x00, 0x01)
                {
                    IO (Decode16,
                        0x03F8,             // Range Minimum
                        0x03F8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {4}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x02F8,             // Range Minimum
                        0x02F8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {3}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03E8,             // Range Minimum
                        0x03E8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {4}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x02E8,             // Range Minimum
                        0x02E8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {3}
                }
                EndDependentFn ()
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (CHKM (Zero))
                {
                    GETR (Zero, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                    If (Local0)
                    {
                        Return (0x0F)
                    }
                    Else
                    {
                        Return (0x0D)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (RSRC, \_SB.PCI0.LPCB.UAR1._Y20._MIN, IO11)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.UAR1._Y20._MAX, IO12)  // _MAX: Maximum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.UAR1._Y21._INT, IRQ1)  // _INT: Interrupts
                GETR (Zero, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                IO11 = Local0
                IO12 = Local0
                IRQ1 = Local2
                Return (RSRC) /* \_SB_.PCI0.LPCB.UAR1.RSRC */
            }

            Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, 0x04, IO11)
                CreateWordField (Arg0, 0x09, IRQ1)
                SETR (Zero, IO11, Zero, IRQ1, Zero)
            }

            Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
            {
                SETR (Zero, Zero, Zero, Zero, Zero)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                If (CHKM (Zero))
                {
                    SETM (Zero)
                }
            }
        }

        Device (UAR2)
        {
            Name (_HID, EisaId ("PNP0501") /* 16550A-compatible COM Serial Port */)  // _HID: Hardware ID
            Name (_UID, 0x02)  // _UID: Unique ID
            Name (RSRC, ResourceTemplate ()
            {
                IO (Decode16,
                    0x02F8,             // Range Minimum
                    0x02F8,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    _Y22)
                IRQNoFlags (_Y23)
                    {3}
            })
            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03F8,             // Range Minimum
                        0x03F8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {4}
                }
                StartDependentFn (0x00, 0x01)
                {
                    IO (Decode16,
                        0x02F8,             // Range Minimum
                        0x02F8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {3}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03E8,             // Range Minimum
                        0x03E8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {4}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x02E8,             // Range Minimum
                        0x02E8,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IRQNoFlags ()
                        {3}
                }
                EndDependentFn ()
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (CHKM (One))
                {
                    GETR (One, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                    If (Local0)
                    {
                        Return (0x0F)
                    }
                    Else
                    {
                        Return (0x0D)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (RSRC, \_SB.PCI0.LPCB.UAR2._Y22._MIN, IO11)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.UAR2._Y22._MAX, IO12)  // _MAX: Maximum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.UAR2._Y23._INT, IRQ1)  // _INT: Interrupts
                GETR (One, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                IO11 = Local0
                IO12 = Local0
                IRQ1 = Local2
                Return (RSRC) /* \_SB_.PCI0.LPCB.UAR2.RSRC */
            }

            Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, 0x04, IO11)
                CreateWordField (Arg0, 0x09, IRQ1)
                SETR (One, IO11, Zero, IRQ1, Zero)
            }

            Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
            {
                SETR (One, Zero, Zero, Zero, Zero)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                If (CHKM (One))
                {
                    SETM (One)
                }
            }
        }

        Device (LPT)
        {
            Name (_HID, EisaId ("PNP0400") /* Standard LPT Parallel Port */)  // _HID: Hardware ID
            Name (RSRC, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0378,             // Range Minimum
                    0x0378,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    _Y24)
                IO (Decode16,
                    0x0778,             // Range Minimum
                    0x0778,             // Range Maximum
                    0x01,               // Alignment
                    0x04,               // Length
                    _Y25)
                IRQNoFlags (_Y26)
                    {7}
            })
            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                StartDependentFn (0x00, 0x01)
                {
                    IO (Decode16,
                        0x0378,             // Range Minimum
                        0x0378,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0778,             // Range Minimum
                        0x0778,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {7}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x0278,             // Range Minimum
                        0x0278,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0678,             // Range Minimum
                        0x0678,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {7}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03BC,             // Range Minimum
                        0x03BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IO (Decode16,
                        0x07BC,             // Range Minimum
                        0x07BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {7}
                }
                StartDependentFn (0x00, 0x01)
                {
                    IO (Decode16,
                        0x0378,             // Range Minimum
                        0x0378,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0778,             // Range Minimum
                        0x0778,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {5}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x0278,             // Range Minimum
                        0x0278,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0678,             // Range Minimum
                        0x0678,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {5}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03BC,             // Range Minimum
                        0x03BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IO (Decode16,
                        0x07BC,             // Range Minimum
                        0x07BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {5}
                }
                EndDependentFn ()
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (CHKM (0x04))
                {
                    GETR (0x04, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                    If (Local0)
                    {
                        Return (0x0F)
                    }
                    Else
                    {
                        Return (0x0D)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (RSRC, \_SB.PCI0.LPCB.LPT._Y24._MIN, IO11)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.LPT._Y24._MAX, IO12)  // _MAX: Maximum Base Address
                CreateByteField (RSRC, \_SB.PCI0.LPCB.LPT._Y24._LEN, IO1L)  // _LEN: Length
                CreateWordField (RSRC, \_SB.PCI0.LPCB.LPT._Y25._MIN, IO21)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.LPT._Y25._MAX, IO22)  // _MAX: Maximum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.LPT._Y26._INT, IRQ1)  // _INT: Interrupts
                GETR (0x04, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                IO11 = Local0
                IO12 = Local0
                If ((Local0 == 0x03BC))
                {
                    IO1L = 0x04
                }
                Else
                {
                    IO1L = 0x08
                }

                IO21 = (Local0 + 0x0400)
                IO22 = IO21 /* \_SB_.PCI0.LPCB.LPT_._CRS.IO21 */
                IRQ1 = Local2
                Return (RSRC) /* \_SB_.PCI0.LPCB.LPT_.RSRC */
            }

            Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, 0x04, IO11)
                CreateWordField (Arg0, 0x11, IRQ1)
                SETR (0x04, IO11, Zero, IRQ1, Zero)
            }

            Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
            {
                SETR (0x04, Zero, Zero, Zero, Zero)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                If (CHKM (0x04))
                {
                    SETM (0x04)
                }
            }
        }

        Device (ECP)
        {
            Name (_HID, EisaId ("PNP0401") /* ECP Parallel Port */)  // _HID: Hardware ID
            Name (RSRC, ResourceTemplate ()
            {
                IO (Decode16,
                    0x0378,             // Range Minimum
                    0x0378,             // Range Maximum
                    0x01,               // Alignment
                    0x08,               // Length
                    _Y27)
                IO (Decode16,
                    0x0778,             // Range Minimum
                    0x0778,             // Range Maximum
                    0x01,               // Alignment
                    0x04,               // Length
                    _Y28)
                IRQNoFlags (_Y29)
                    {7}
                DMA (Compatibility, NotBusMaster, Transfer8, _Y2A)
                    {}
            })
            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                StartDependentFn (0x00, 0x01)
                {
                    IO (Decode16,
                        0x0378,             // Range Minimum
                        0x0378,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0778,             // Range Minimum
                        0x0778,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {7}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x0278,             // Range Minimum
                        0x0278,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0678,             // Range Minimum
                        0x0678,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {7}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03BC,             // Range Minimum
                        0x03BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IO (Decode16,
                        0x07BC,             // Range Minimum
                        0x07BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {7}
                }
                StartDependentFn (0x00, 0x01)
                {
                    IO (Decode16,
                        0x0378,             // Range Minimum
                        0x0378,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0778,             // Range Minimum
                        0x0778,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {5}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x0278,             // Range Minimum
                        0x0278,             // Range Maximum
                        0x01,               // Alignment
                        0x08,               // Length
                        )
                    IO (Decode16,
                        0x0678,             // Range Minimum
                        0x0678,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {5}
                }
                StartDependentFnNoPri ()
                {
                    IO (Decode16,
                        0x03BC,             // Range Minimum
                        0x03BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IO (Decode16,
                        0x07BC,             // Range Minimum
                        0x07BC,             // Range Maximum
                        0x01,               // Alignment
                        0x04,               // Length
                        )
                    IRQNoFlags ()
                        {5}
                }
                EndDependentFn ()
                DMA (Compatibility, NotBusMaster, Transfer8, )
                    {1,3}
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (CHKM (0x05))
                {
                    GETR (0x05, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                    If (Local0)
                    {
                        Return (0x0F)
                    }
                    Else
                    {
                        Return (0x0D)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (RSRC, \_SB.PCI0.LPCB.ECP._Y27._MIN, IO11)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.ECP._Y27._MAX, IO12)  // _MAX: Maximum Base Address
                CreateByteField (RSRC, \_SB.PCI0.LPCB.ECP._Y27._LEN, IO1L)  // _LEN: Length
                CreateWordField (RSRC, \_SB.PCI0.LPCB.ECP._Y28._MIN, IO21)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.ECP._Y28._MAX, IO22)  // _MAX: Maximum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.ECP._Y29._INT, IRQ1)  // _INT: Interrupts
                CreateByteField (RSRC, \_SB.PCI0.LPCB.ECP._Y2A._DMA, DMA1)  // _DMA: Direct Memory Access
                GETR (0x05, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                IO11 = Local0
                IO12 = Local0
                If ((Local0 == 0x03BC))
                {
                    IO1L = 0x04
                }
                Else
                {
                    IO1L = 0x08
                }

                IO21 = (Local0 + 0x0400)
                IO22 = IO21 /* \_SB_.PCI0.LPCB.ECP_._CRS.IO21 */
                IRQ1 = Local2
                DMA1 = Local3
                Return (RSRC) /* \_SB_.PCI0.LPCB.ECP_.RSRC */
            }

            Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, 0x04, IO11)
                CreateWordField (Arg0, 0x11, IRQ1)
                CreateByteField (Arg0, 0x14, DMA1)
                SETR (0x05, IO11, Zero, IRQ1, DMA1)
            }

            Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
            {
                SETR (0x05, Zero, Zero, Zero, Zero)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                If (CHKM (0x05))
                {
                    SETM (0x05)
                }
            }
        }

        Device (FDC)
        {
            Name (_HID, EisaId ("PNP0700"))  // _HID: Hardware ID
            Name (RSRC, ResourceTemplate ()
            {
                IO (Decode16,
                    0x03F0,             // Range Minimum
                    0x03F0,             // Range Maximum
                    0x01,               // Alignment
                    0x06,               // Length
                    _Y2B)
                IO (Decode16,
                    0x03F7,             // Range Minimum
                    0x03F7,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    _Y2C)
                IRQNoFlags (_Y2D)
                    {6}
                DMA (Compatibility, NotBusMaster, Transfer8, _Y2E)
                    {2}
            })
            Name (_PRS, ResourceTemplate ()  // _PRS: Possible Resource Settings
            {
                IO (Decode16,
                    0x03F0,             // Range Minimum
                    0x03F0,             // Range Maximum
                    0x01,               // Alignment
                    0x06,               // Length
                    )
                IO (Decode16,
                    0x03F7,             // Range Minimum
                    0x03F7,             // Range Maximum
                    0x01,               // Alignment
                    0x01,               // Length
                    )
                IRQNoFlags ()
                    {6}
                DMA (Compatibility, NotBusMaster, Transfer8, )
                    {2}
            })
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (CHKM (0x07))
                {
                    GETR (0x07, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                    If (Local0)
                    {
                        Return (0x0F)
                    }
                    Else
                    {
                        Return (0x0D)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                CreateWordField (RSRC, \_SB.PCI0.LPCB.FDC._Y2B._MIN, IO11)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.FDC._Y2B._MAX, IO12)  // _MAX: Maximum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.FDC._Y2C._MIN, IO21)  // _MIN: Minimum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.FDC._Y2C._MAX, IO22)  // _MAX: Maximum Base Address
                CreateWordField (RSRC, \_SB.PCI0.LPCB.FDC._Y2D._INT, IRQ1)  // _INT: Interrupts
                CreateByteField (RSRC, \_SB.PCI0.LPCB.FDC._Y2E._DMA, DMA1)  // _DMA: Direct Memory Access
                GETR (0x07, RefOf (Local0), RefOf (Local1), RefOf (Local2), RefOf (Local3))
                IO11 = Local0
                IO12 = Local0
                IO21 = (Local0 + 0x07)
                IO22 = IO21 /* \_SB_.PCI0.LPCB.FDC_._CRS.IO21 */
                IRQ1 = Local2
                DMA1 = Local3
                Return (RSRC) /* \_SB_.PCI0.LPCB.FDC_.RSRC */
            }

            Method (_SRS, 1, NotSerialized)  // _SRS: Set Resource Settings
            {
                CreateWordField (Arg0, 0x04, IO11)
                CreateWordField (Arg0, 0x11, IRQ1)
                CreateByteField (Arg0, 0x14, DMA1)
                SETR (0x07, IO11, Zero, IRQ1, DMA1)
            }

            Method (_DIS, 0, NotSerialized)  // _DIS: Disable Device
            {
                SETR (0x07, Zero, Zero, Zero, Zero)
            }

            Method (_FDE, 0, NotSerialized)  // _FDE: Floppy Disk Enumerate
            {
                If (FDS0)
                {
                    FDEB [Zero] = One
                }

                If (FDS1)
                {
                    FDEB [0x04] = One
                }

                Return (FDEB) /* \_SB_.PCI0.LPCB.FDC_.FDEB */
            }

            Name (FDEB, Buffer (0x14)
            {
                /* 0000 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                /* 0010 */  0x00, 0x00, 0x00, 0x00                           // ....
            })
            Device (DRV0)
            {
                Name (_ADR, Zero)  // _ADR: Address
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If (FDS0)
                    {
                        Local7 = 0x0F
                    }
                    Else
                    {
                        Local7 = Zero
                    }

                    Return (Local7)
                }

                Method (_FDI, 0, NotSerialized)  // _FDI: Floppy Drive Information
                {
                    If ((FDS1 || (FDS0 != 0x04)))
                    {
                        MKFP (FDS0)
                    }

                    Return (FPPK) /* \_SB_.PCI0.LPCB.FDC_.FPPK */
                }
            }

            Device (DRV1)
            {
                Name (_ADR, One)  // _ADR: Address
                Method (_STA, 0, NotSerialized)  // _STA: Status
                {
                    If (FDS1)
                    {
                        Local7 = 0x0F
                    }
                    Else
                    {
                        Local7 = Zero
                    }

                    Return (Local7)
                }

                Method (_FDI, 0, NotSerialized)  // _FDI: Floppy Drive Information
                {
                    MKFP (FDS1)
                    Return (FPPK) /* \_SB_.PCI0.LPCB.FDC_.FPPK */
                }
            }

            Method (MKFP, 1, NotSerialized)
            {
                If ((Arg0 == One))
                {
                    FPBF = FP5D /* \_SB_.PCI0.LPCB.FDC_.FP5D */
                }
                ElseIf ((Arg0 == 0x02))
                {
                    FPBF = FP5H /* \_SB_.PCI0.LPCB.FDC_.FP5H */
                }
                ElseIf ((Arg0 == 0x03))
                {
                    FPBF = FP3D /* \_SB_.PCI0.LPCB.FDC_.FP3D */
                }
                ElseIf ((Arg0 == 0x04))
                {
                    FPBF = FP3H /* \_SB_.PCI0.LPCB.FDC_.FP3H */
                }
                ElseIf ((Arg0 == 0x06))
                {
                    FPBF = FP3E /* \_SB_.PCI0.LPCB.FDC_.FP3E */
                }

                If (FDS1)
                {
                    FPBF [Zero] = 0x02
                }

                Local0 = Zero
                While ((0x10 > Local0))
                {
                    FPPK [Local0] = DerefOf (FPBF [Local0])
                    Local0++
                }
            }

            Name (FPPK, Package (0x10)
            {
                One, 
                0x04, 
                0x4F, 
                0x12, 
                One, 
                0xDF, 
                0x02, 
                0x25, 
                0x02, 
                0x12, 
                0x1B, 
                0xFF, 
                0x6C, 
                0xF6, 
                0x0F, 
                0x05
            })
            Name (FPBF, Buffer (0x10){})
            Name (FP5D, Buffer (0x10)
            {
                /* 0000 */  0x01, 0x01, 0x27, 0x09, 0x01, 0xDF, 0x02, 0x25,  // ..'....%
                /* 0008 */  0x02, 0x09, 0x2A, 0xFF, 0x50, 0xF6, 0x0F, 0x06   // ..*.P...
            })
            Name (FP5H, Buffer (0x10)
            {
                /* 0000 */  0x01, 0x02, 0x4F, 0x0F, 0x01, 0xDF, 0x04, 0x25,  // ..O....%
                /* 0008 */  0x02, 0x0F, 0x1B, 0xFF, 0x54, 0xF6, 0x0F, 0x06   // ....T...
            })
            Name (FP3D, Buffer (0x10)
            {
                /* 0000 */  0x01, 0x03, 0x4F, 0x09, 0x01, 0xEF, 0x02, 0x25,  // ..O....%
                /* 0008 */  0x02, 0x09, 0x1B, 0xFF, 0x50, 0xF6, 0x0F, 0x05   // ....P...
            })
            Name (FP3H, Buffer (0x10)
            {
                /* 0000 */  0x01, 0x04, 0x4F, 0x12, 0x01, 0xDF, 0x02, 0x25,  // ..O....%
                /* 0008 */  0x02, 0x12, 0x1B, 0xFF, 0x6C, 0xF6, 0x0F, 0x05   // ....l...
            })
            Name (FP3E, Buffer (0x10)
            {
                /* 0000 */  0x01, 0x06, 0x4F, 0x24, 0x01, 0xAA, 0x08, 0x25,  // ..O$...%
                /* 0008 */  0x02, 0x24, 0x1B, 0xFF, 0x54, 0xF6, 0x0F, 0x05   // .$..T...
            })
        }

        Scope (\_SB)
        {
            Name (TCGP, Buffer (0x08)
            {
                 0x1F, 0xE0, 0x1F, 0x01, 0x02, 0x04, 0x08, 0xF0   // ........
            })
            CreateByteField (TCGP, Zero, PPRQ)
            CreateByteField (TCGP, One, PPL1)
            CreateByteField (TCGP, 0x02, PPRP)
            CreateByteField (TCGP, 0x03, TPRS)
            CreateByteField (TCGP, 0x04, PPOR)
            CreateByteField (TCGP, 0x05, TPMV)
            CreateByteField (TCGP, 0x06, MOR)
            CreateByteField (TCGP, 0x07, TVEN)
            OperationRegion (TCGC, SystemIO, 0x72, 0x02)
            Field (TCGC, ByteAcc, Lock, Preserve)
            {
                TIDX,   8, 
                TPDA,   8
            }

            IndexField (TIDX, TPDA, ByteAcc, Lock, Preserve)
            {
                Offset (0x40), 
                TPP1,   8, 
                PPLO,   8, 
                TPP3,   8
            }

            OperationRegion (SMIP, SystemIO, 0xB2, 0x02)
            Field (SMIP, WordAcc, NoLock, Preserve)
            {
                SMIT,   8, 
                SMID,   8
            }
        }

        OperationRegion (TPMF, SystemMemory, 0xFFFF0000, 0xAA55)
        Field (TPMF, AnyAcc, Lock, Preserve)
        {
            PPIP,   8, 
            PPIC,   8
        }

        Device (TPM)
        {
            Name (TMPV, Zero)
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                If ((TVID == 0x15D1))
                {
                    Return (0x0201D824)
                }

                If (((TVID == 0x1050) || (TVID == 0x100B)))
                {
                    Return (0x0010A35C)
                }

                If ((TVID == 0x19FA))
                {
                    Return (0x0435CF4D)
                }

                If ((TDID == 0x1002))
                {
                    Return (0x02016D08)
                }

                If ((TDID == 0x1001))
                {
                    Return (0x01016D08)
                }

                If ((TVID == 0x1114))
                {
                    Return (0x00128D06)
                }

                Return (0x310CD041)
            }

            Name (_CID, EisaId ("PNP0C31"))  // _CID: Compatible ID
            Name (_UID, One)  // _UID: Unique ID
            OperationRegion (TMMB, SystemMemory, 0xFED40000, 0x1000)
            Field (TMMB, ByteAcc, Lock, Preserve)
            {
                ACCS,   8, 
                Offset (0x18), 
                TSTA,   8, 
                TBCA,   8, 
                Offset (0xF00), 
                TVID,   16, 
                TDID,   16
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((ACCS == 0xFF))
                {
                    Return (Zero)
                }
                ElseIf ((TPMP == One))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
            {
                Memory32Fixed (ReadOnly,
                    0xFED40000,         // Address Base
                    0x00005000,         // Address Length
                    )
            })
            Method (UCMP, 2, NotSerialized)
            {
                If ((0x10 != SizeOf (Arg0)))
                {
                    Return (Zero)
                }

                If ((0x10 != SizeOf (Arg1)))
                {
                    Return (Zero)
                }

                Local0 = Zero
                While ((Local0 < 0x10))
                {
                    If ((DerefOf (Arg0 [Local0]) != DerefOf (Arg1 [Local0]
                        )))
                    {
                        Return (Zero)
                    }

                    Local0++
                }

                Return (One)
            }

            Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
            {
                Name (TTMP, Buffer (One)
                {
                     0x00                                             // .
                })
                CreateByteField (TTMP, Zero, TMPV)
                If ((UCMP (Arg0, ToUUID ("3dddfaa6-361b-4eb4-a424-8d10089d1653") /* Physical Presence Interface */) == One))
                {
                    If ((Arg2 == Zero))
                    {
                        Return (Buffer (0x02)
                        {
                             0xFF, 0x01                                       // ..
                        })
                    }

                    If ((Arg2 == One))
                    {
                        Return (Buffer (0x04)
                        {
                            "1.2"
                        })
                    }

                    If ((Arg2 == 0x02))
                    {
                        TMPV = TPP3 /* \_SB_.TPP3 */
                        If ((TMPV & TPRS))
                        {
                            If ((DerefOf (Arg3 [Zero]) <= 0x0B))
                            {
                                SMID = DerefOf (Arg3 [Zero])
                                SMIT = 0xC1
                                TPP1 = DerefOf (Arg3 [Zero])
                                Return (Zero)
                            }

                            If (((DerefOf (Arg3 [Zero]) >= 0x0E) && (
                                DerefOf (Arg3 [Zero]) <= 0x12)))
                            {
                                SMID = DerefOf (Arg3 [Zero])
                                SMIT = 0xC1
                                TPP1 = DerefOf (Arg3 [Zero])
                                Return (Zero)
                            }

                            If (((DerefOf (Arg3 [Zero]) == 0x15) || (DerefOf (
                                Arg3 [Zero]) == 0x16)))
                            {
                                SMID = DerefOf (Arg3 [Zero])
                                SMIT = 0xC1
                                TPP1 = DerefOf (Arg3 [Zero])
                                Return (Zero)
                            }

                            Return (One)
                        }

                        Return (0x02)
                    }

                    If ((Arg2 == 0x03))
                    {
                        Name (TMP1, Package (0x02)
                        {
                            Zero, 
                            0xFFFFFFFF
                        })
                        TMPV = TPP1 /* \_SB_.TPP1 */
                        TMP1 [One] = TMPV &= PPRQ /* \_SB_.PPRQ */
                        Return (TMP1) /* \_SB_.PCI0.LPCB.TPM_._DSM.TMP1 */
                    }

                    If ((Arg2 == 0x04))
                    {
                        Return (0x02)
                    }

                    If ((Arg2 == 0x05))
                    {
                        Name (TMP2, Package (0x03)
                        {
                            Zero, 
                            0xFFFFFFFF, 
                            0xFFFFFFFF
                        })
                        TMP2 [One] = PPLO /* \_SB_.PPLO */
                        If ((((((PPLO > 0x16) || (PPLO == 0x0C)) || (
                            PPLO == 0x0D)) || (PPLO == 0x13)) || (PPLO == 0x14)))
                        {
                            TMP2 [0x02] = 0xFFFFFFF1
                            Return (TMP2) /* \_SB_.PCI0.LPCB.TPM_._DSM.TMP2 */
                        }

                        TMPV = TPP1 /* \_SB_.TPP1 */
                        TMPV &= PPRP /* \_SB_.PPRP */
                        If ((TMPV == PPRP))
                        {
                            TMP2 [0x02] = 0xFFFFFFF1
                            Return (TMP2) /* \_SB_.PCI0.LPCB.TPM_._DSM.TMP2 */
                        }

                        TMPV = TPP3 /* \_SB_.TPP3 */
                        If ((TMPV & PPOR))
                        {
                            TMP2 [0x02] = 0xFFFFFFF0
                            Return (TMP2) /* \_SB_.PCI0.LPCB.TPM_._DSM.TMP2 */
                        }

                        TMP2 [0x02] = Zero
                        Return (TMP2) /* \_SB_.PCI0.LPCB.TPM_._DSM.TMP2 */
                    }

                    If ((Arg2 == 0x06))
                    {
                        CreateByteField (Arg3, 0x04, LAN0)
                        CreateByteField (Arg3, 0x05, LAN1)
                        If (((LAN0 == 0x65) || (LAN0 == 0x45)))
                        {
                            If (((LAN1 == 0x6E) || (LAN1 == 0x4E)))
                            {
                                Return (Zero)
                            }
                        }

                        Return (One)
                    }

                    If ((Arg2 == 0x07))
                    {
                        TMPV = TPP3 /* \_SB_.TPP3 */
                        If ((TMPV & TPRS))
                        {
                            If ((DerefOf (Arg3 [Zero]) <= 0x0B))
                            {
                                SMID = DerefOf (Arg3 [Zero])
                                SMIT = 0xC1
                                TPP1 = DerefOf (Arg3 [Zero])
                                Return (Zero)
                            }

                            If (((DerefOf (Arg3 [Zero]) >= 0x0E) && (
                                DerefOf (Arg3 [Zero]) <= 0x12)))
                            {
                                SMID = DerefOf (Arg3 [Zero])
                                SMIT = 0xC1
                                TPP1 = DerefOf (Arg3 [Zero])
                                Return (Zero)
                            }

                            If (((DerefOf (Arg3 [Zero]) == 0x15) || (DerefOf (
                                Arg3 [Zero]) == 0x16)))
                            {
                                SMID = DerefOf (Arg3 [Zero])
                                SMIT = 0xC1
                                TPP1 = DerefOf (Arg3 [Zero])
                                Return (Zero)
                            }

                            Return (One)
                        }

                        Return (0x02)
                    }

                    If ((Arg2 == 0x08))
                    {
                        If ((DerefOf (Arg3 [Zero]) == 0x05))
                        {
                            If ((PPIC > Zero))
                            {
                                Return (0x04)
                            }

                            Return (0x03)
                        }

                        If (((DerefOf (Arg3 [Zero]) >= One) && (
                            DerefOf (Arg3 [Zero]) <= 0x04)))
                        {
                            If ((PPIP > Zero))
                            {
                                Return (0x04)
                            }

                            Return (0x03)
                        }

                        If (((DerefOf (Arg3 [Zero]) >= 0x06) && (
                            DerefOf (Arg3 [Zero]) <= 0x0B)))
                        {
                            If ((PPIP > Zero))
                            {
                                Return (0x04)
                            }

                            Return (0x03)
                        }

                        If (((DerefOf (Arg3 [Zero]) == 0x0E) || ((
                            DerefOf (Arg3 [Zero]) >= 0x15) && (DerefOf (Arg3 [Zero]) <= 
                            0x16))))
                        {
                            If (((PPIP > Zero) && (PPIC > Zero)))
                            {
                                Return (0x04)
                            }

                            Return (0x03)
                        }

                        If (((DerefOf (Arg3 [Zero]) == 0x10) || (DerefOf (
                            Arg3 [Zero]) == 0x12)))
                        {
                            Return (0x03)
                        }

                        If (((DerefOf (Arg3 [Zero]) == Zero) || ((DerefOf (
                            Arg3 [Zero]) == 0x0F) || (DerefOf (Arg3 [Zero]) == 0x11))))
                        {
                            Return (0x04)
                        }

                        Return (Zero)
                    }

                    Return (One)
                }

                If ((UCMP (Arg0, ToUUID ("376054ed-cc13-4675-901c-4756d7f2d45d") /* Unknown UUID */) == One))
                {
                    If ((Arg2 == Zero))
                    {
                        Return (Buffer (One)
                        {
                             0x03                                             // .
                        })
                    }

                    If ((Arg2 == One))
                    {
                        TMPV = DerefOf (Arg3 [Zero])
                        TMPV &= One
                        If ((TMPV == Zero))
                        {
                            MOR = Zero
                            Return (Zero)
                        }

                        If ((TMPV == One))
                        {
                            MOR = One
                            Return (Zero)
                        }
                    }

                    Return (One)
                }

                Return (Buffer (One)
                {
                     0x00                                             // .
                })
            }
        }

        Scope (\)
        {
            Mutex (FJMX, 0x00)
            Method (FSMI, 3, NotSerialized)
            {
                Acquire (FJMX, 0xFFFF)
                BCMD = Arg0
                DID = Arg1
                DIDS = Arg2
                TRPE = SWSV /* \SWSV */
                Local0 = DID /* \DID_ */
                Release (FJMX)
                BCMD = Zero
                Return (Local0)
            }
        }
    }

    Scope (_SB)
    {
        Scope (\)
        {
            Name (WBTN, Zero)
            Name (NGTM, Zero)
            Name (LSBL, Zero)
            Name (LSBF, Zero)
            Name (LEDI, Zero)
            Name (BTNI, Zero)
            Name (BNBF, Buffer (0x20){})
            Name (BNSP, Zero)
            Name (BNGP, Zero)
            Name (BNCT, Zero)
            Name (QKBE, Zero)
            Name (LIDF, Zero)
            Name (WSEF, Zero)
            Name (DPCI, Zero)
            Name (DPCS, Zero)
            Name (BYCI, Zero)
            Name (BTCI, Zero)
        }

        Device (FEXT)
        {
            Name (_HID, "FUJ02E3")  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                LINI ()
                BNSP = Zero
                BNGP = Zero
                BNCT = Zero
                IRBC = Zero
                IRBF = Zero
                BTNI = Zero
                If (SISA)
                {
                    BTNI |= 0x00010000
                    BTNI |= 0x0100
                    BTNI |= One
                }
                ElseIf (SISB)
                {
                    ECCI |= 0x08
                }

                If (ODEF)
                {
                    BYCI = One
                    DPCI |= BYCI /* \BYCI */
                }

                If (BLEN)
                {
                    BTCI = 0x0400
                    DPCI |= BTCI /* \BTCI */
                }

                HYBT = Zero
            }

            Method (FUNC, 4, Serialized)
            {
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = 0x80000000
                _T_0 = Arg0
                If ((_T_0 == 0x1000))
                {
                    Local0 = S000 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1001))
                {
                    Local0 = S001 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1002))
                {
                    Local0 = S002 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1005))
                {
                    Local0 = S005 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1006))
                {
                    Local0 = S006 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x80001006))
                {
                    If ((Arg1 == 0x21))
                    {
                        If ((Arg2 == One))
                        {
                            ^^CMB1.EBIF ()
                        }
                        ElseIf ((Arg2 == 0x02))
                        {
                            ^^CMB2.EBIF ()
                        }
                    }
                }
                ElseIf ((_T_0 == 0x1007))
                {
                    Local0 = S007 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1008))
                {
                    Local0 = S008 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1009))
                {
                    Local0 = S009 (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x100A))
                {
                    Local0 = S00A (Arg1, Arg2, Arg3)
                }
                ElseIf ((_T_0 == 0x1013))
                {
                    Local0 = S013 (Arg1, Arg2, Arg3)
                }

                Return (Local0)
            }

            Method (SSMI, 4, NotSerialized)
            {
                QAG1 = Arg0
                QAG2 = Arg1
                QAG3 = Arg2
                Return (FSMI (0x87, Arg3, Zero))
            }

            Method (S000, 3, NotSerialized)
            {
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = Zero
                _T_0 = Arg0
                If ((_T_0 == Zero))
                {
                    Local0 |= 0x00020000
                    Local0 |= 0x00010000
                    Local0 |= 0x0100
                    Local0 |= 0x20
                }
                ElseIf ((_T_0 == One))
                {
                    Local0 |= (QKBE << 0x10)
                    QKBE = Zero
                    Local0 |= (LIDF << 0x08)
                    LIDF = Zero
                    Local0 |= (WSEF << 0x05)
                    WSEF = Zero
                }
                ElseIf ((_T_0 == 0x02)){}
                ElseIf ((_T_0 == 0x04))
                {
                    Local0 |= (^^LID._LID () << 0x08)
                    Local0 |= (RFSW << 0x05)
                }
                ElseIf ((_T_0 == 0x05))
                {
                    Arg1 = ((Arg2 << 0x10) | (Arg1 & 0xFFFF))
                    Local0 = FSMI (0x91, Arg0, Arg1)
                }
                Else
                {
                    Local0 = 0x80000000
                }

                Return (Local0)
            }

            Method (S001, 3, NotSerialized)
            {
                Local0 = 0x80000000
                If ((Arg0 == Zero))
                {
                    Local0 = LEDI /* \LEDI */
                }
                ElseIf (((Arg0 == One) | (Arg0 == 0x02)))
                {
                    Local2 = LEDI /* \LEDI */
                    If ((Local2 & 0x4000))
                    {
                        Local2 |= 0x00010000
                    }

                    If (!(Arg1 & Local2))
                    {
                        Local0 = Zero
                    }
                    Else
                    {
                        Local3 = Arg0
                        Arg1 <<= 0x08
                        Local3 |= Arg1
                        Local4 = Arg2
                        Local0 = FSMI (0x7F, Local3, Local4)
                    }
                }

                Return (Local0)
            }

            Method (S002, 3, NotSerialized)
            {
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = 0x80000000
                _T_0 = Arg0
                If ((_T_0 == Zero))
                {
                    Local0 = BTNI /* \BTNI */
                }
                ElseIf ((_T_0 == One))
                {
                    Local0 = GIRB ()
                }
                ElseIf ((_T_0 == 0x02))
                {
                    Local3 = 0x02
                    Local0 = FSMI (0x80, Local3, Zero)
                }
                ElseIf ((_T_0 == 0x03))
                {
                    If (Arg1)
                    {
                        Local1 = ~Arg1
                        Local2 = (Arg2 & Arg1)
                        WBTN = ((WBTN & Local1) | Local2)
                        Local3 = ((WBTN << 0x08) | 0x03)
                        FSMI (0x80, Local3, Zero)
                    }

                    Local0 = WBTN /* \WBTN */
                }

                Return (Local0)
            }

            Method (SIRB, 1, NotSerialized)
            {
                If ((BNCT < 0x10))
                {
                    CreateWordField (BNBF, BNSP, BNP1)
                    BNP1 = Arg0
                    BNCT++
                    BNSP += 0x02
                    If ((BNSP >= 0x20))
                    {
                        BNSP = Zero
                    }
                }
            }

            Method (GIRB, 0, NotSerialized)
            {
                If (BNCT)
                {
                    CreateWordField (BNBF, BNGP, BNP2)
                    Local0 = BNP2 /* \_SB_.FEXT.GIRB.BNP2 */
                    Local0 |= 0x40000000
                    BNCT--
                    BNGP += 0x02
                    If ((BNGP >= 0x20))
                    {
                        BNGP = Zero
                    }
                }
                Else
                {
                    Local0 = Zero
                }

                Local0 &= 0xFFFF0FFF
                Return (Local0)
            }

            Method (S005, 3, NotSerialized)
            {
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = 0x80000000
                _T_0 = Arg0
                If ((_T_0 == Zero))
                {
                    Local0 = DPCI /* \DPCI */
                }
                ElseIf ((_T_0 == One))
                {
                    If ((Arg1 & BYCI))
                    {
                        If ((Arg2 & BYCI))
                        {
                            If ((BY1C == Zero))
                            {
                                ^^PCI0.SAT0.EOFF ()
                            }

                            DPCS |= BYCI /* \BYCI */
                        }
                        Else
                        {
                            If ((BY1C == Zero))
                            {
                                ^^PCI0.SAT0.EON ()
                            }

                            DPCS &= ~BYCI
                        }
                    }

                    If ((Arg1 & BTCI))
                    {
                        If ((Arg2 & BTCI))
                        {
                            BLON = Zero
                            DPCS |= BTCI /* \BTCI */
                        }
                        Else
                        {
                            If (RFSW)
                            {
                                BLON = One
                            }

                            DPCS &= ~BTCI
                        }
                    }

                    Local0 = (DPCS & DPCI) /* \DPCI */
                }

                Return (Local0)
            }

            Method (S006, 3, NotSerialized)
            {
                Name (_T_3, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_2, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_1, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = 0x80000000
                If (ECOK)
                {
                    _T_0 = Arg0
                    If ((_T_0 == Zero))
                    {
                        Local0 = ECCI /* \ECCI */
                    }
                    ElseIf ((_T_0 == 0x10))
                    {
                        _T_1 = Arg1
                        If ((_T_1 == Zero))
                        {
                            Local0 = 0xFD70
                        }
                        ElseIf ((_T_1 == 0x0100))
                        {
                            Local0 = ((TCST << 0x08) | PDAT) /* \PDAT */
                        }
                        Else
                        {
                            Local2 = ((Arg1 >> 0x08) & 0xFF)
                            ECG1 = (Arg1 & 0xFF)
                            _T_2 = Local2
                            If ((_T_2 == Zero))
                            {
                                ECGM = 0x23
                            }
                            ElseIf ((_T_2 == One))
                            {
                                ECGM = 0x43
                            }
                            ElseIf (((Local2 >= 0x04) && (Local2 <= 0xFF)))
                            {
                                ECGM = (Local2 + One)
                            }
                            Else
                            {
                                Return (Local0)
                            }

                            Local1 = Zero
                            While ((ECGM && (Local1 < 0x64)))
                            {
                                Sleep (One)
                                Local1++
                            }

                            If ((Local1 >= 0x64))
                            {
                                Local0 = 0x80000001
                            }
                            Else
                            {
                                Local0 = ((ECG2 << 0x08) | ECG3) /* \ECG3 */
                            }
                        }
                    }
                    ElseIf ((_T_0 == 0x11))
                    {
                        Local2 = ((Arg1 >> 0x08) & 0xFF)
                        ECG1 = (Arg1 & 0xFF)
                        ECG2 = ((Arg2 >> 0x08) & 0xFF)
                        ECG3 = (Arg2 & 0xFF)
                        _T_3 = Local2
                        If ((_T_3 == Zero))
                        {
                            ECGM = 0x22
                        }
                        ElseIf ((_T_3 == One))
                        {
                            ECGM = 0x42
                        }
                        ElseIf (((Local2 >= 0x04) && (Local2 <= 0xFF)))
                        {
                            ECGM = Local2
                        }

                        Local1 = Zero
                        While ((ECGM && (Local1 < 0x64)))
                        {
                            Sleep (One)
                            Local1++
                        }

                        If ((Local1 >= 0x64))
                        {
                            Local0 = 0x80000001
                        }
                        Else
                        {
                            Local0 = Zero
                        }
                    }
                    ElseIf ((_T_0 == 0x12))
                    {
                        Local0 = GINT /* \GINT */
                        GINT = Zero
                    }
                    ElseIf ((_T_0 == 0x20))
                    {
                        ECD3 = ((Arg1 & 0xFF000000) >> 0x18)
                        ECD2 = ((Arg1 & 0x00FF0000) >> 0x10)
                        ECD1 = ((Arg1 & 0xFF00) >> 0x08)
                        ECCM = (Arg1 & 0xFF)
                        Local1 = Zero
                        While ((ECCM && (Local1 < 0x64)))
                        {
                            Sleep (One)
                            Local1++
                        }

                        If ((Local1 >= 0x64))
                        {
                            Local0 = 0x80000001
                        }
                        Else
                        {
                            Local0 = (((ECD3 << 0x10) | (ECD2 << 0x08)) | 
                                ECD1) /* \ECD1 */
                        }
                    }
                    ElseIf ((_T_0 == 0x21))
                    {
                        ECB3 = ((Arg1 & 0xFF000000) >> 0x18)
                        ECB2 = ((Arg1 & 0x00FF0000) >> 0x10)
                        ECB1 = ((Arg1 & 0xFF00) >> 0x08)
                        ECBM = (Arg1 & 0xFF)
                        Local1 = Zero
                        While ((ECBM && (Local1 < 0x64)))
                        {
                            Sleep (One)
                            Local1++
                        }

                        If ((Local1 >= 0x64))
                        {
                            Local0 = 0x80000001
                        }
                        Else
                        {
                            Local0 = (((ECB3 << 0x10) | (ECB2 << 0x08)) | 
                                ECB1) /* \ECB1 */
                        }
                    }
                    ElseIf ((_T_0 == 0x30))
                    {
                        Local0 = 0x80000001
                        Local1 = ((Arg1 & 0xFF00) >> 0x08)
                        Local2 = ((Arg1 & 0xFFFF0000) >> 0x10)
                        If (((Local2 == 0xFD70) || (Local2 == 0xFD74)))
                        {
                            PMID = Local1
                            Local0 = PMDT /* \PMDT */
                        }
                    }
                    ElseIf ((_T_0 == 0x31))
                    {
                        Local0 = 0x80000001
                        Local1 = (Arg1 & 0xFF)
                        Local2 = ((Arg1 & 0xFF00) >> 0x08)
                        Local3 = ((Arg1 & 0xFFFF0000) >> 0x10)
                        If (((Local3 == 0xFD70) || (Local3 == 0xFD74)))
                        {
                            PMID = Local2
                            PMDT = Local1
                            Local0 = Zero
                        }
                    }
                }

                Return (Local0)
            }

            Method (S007, 3, NotSerialized)
            {
                Name (_T_2, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_1, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = 0x80000000
                _T_0 = Arg0
                If ((_T_0 == Zero))
                {
                    _T_1 = Arg1
                    If ((_T_1 == Zero))
                    {
                        Local0 = One
                    }
                    ElseIf ((_T_1 == 0x10))
                    {
                        Local0 = PSTM /* External reference */
                    }
                }
                ElseIf ((_T_0 == One))
                {
                    _T_2 = Arg1
                    If ((_T_2 == Zero))
                    {
                        Local0 = RPPC /* \RPPC */
                    }
                    ElseIf ((_T_2 == One))
                    {
                        If ((Arg2 <= PSTM))
                        {
                            RPPC = (Arg2 & 0x0F)
                            If (CondRefOf (\_PR.CPU0._PPC, Local1))
                            {
                                \_PR.CPU0._PPC = RPPC /* \RPPC */
                                ^^PCI0.LPCB.PPCC ()
                            }

                            Local0 = Zero
                        }
                    }
                }

                Return (Local0)
            }

            Method (S008, 3, NotSerialized)
            {
                Local0 = 0x80000000
                If ((Arg0 == Zero))
                {
                    If ((Arg1 == Zero))
                    {
                        Local0 = Zero
                    }
                    ElseIf ((Arg1 == One))
                    {
                        If ((OSYS >= 0x07D6))
                        {
                            Local0 = 0x02
                        }
                        Else
                        {
                            Local0 = Zero
                        }
                    }
                    ElseIf (((Arg1 >= 0x02) && (Arg1 <= 0x05)))
                    {
                        Local0 = SSMI (Arg0, Arg1, Arg2, Zero)
                    }
                }
                ElseIf (((Arg0 >= One) && (Arg0 <= 0x02)))
                {
                    Local0 = SSMI (Arg0, Arg1, Arg2, Zero)
                }

                Return (Local0)
            }

            Method (S009, 3, NotSerialized)
            {
                Local0 = 0x80000000
                If ((Arg0 == 0x20))
                {
                    If ((Arg1 == One))
                    {
                        Local0 = HMAR ()
                    }
                    ElseIf ((Arg1 == 0x02))
                    {
                        Local0 = HMFX (Arg2)
                    }
                    Else
                    {
                        Local0 = 0x80000001
                    }
                }
                ElseIf ((Arg0 == 0x21))
                {
                    Local0 = HWMR (Arg1)
                }

                Return (Local0)
            }

            Method (HMAR, 0, NotSerialized)
            {
                Return (0x0101)
            }

            Method (HMFX, 1, NotSerialized)
            {
                If ((Arg0 == One))
                {
                    Local0 = 0x0100
                }
                ElseIf ((Arg0 == 0x02))
                {
                    Local0 = Zero
                }
                ElseIf ((Arg0 == 0x04))
                {
                    Local0 = Zero
                }
                ElseIf ((Arg0 == 0x08))
                {
                    Local0 = Zero
                }
                ElseIf ((Arg0 == 0x10))
                {
                    Local0 = Zero
                }
                ElseIf ((Arg0 == 0x20))
                {
                    Local0 = Zero
                }
                ElseIf ((Arg0 == 0x40))
                {
                    Local0 = Zero
                }
                ElseIf ((Arg0 == 0x80))
                {
                    Local0 = Zero
                }
                Else
                {
                    Local0 = 0x80000001
                }

                Return (Local0)
            }

            Method (HWMR, 1, NotSerialized)
            {
                Local2 = 0x80000001
                If ((Arg0 == One))
                {
                    Local1 = S006 (0x10, 0x0120, Zero)
                    S006 (0x11, 0x0120, 0xFF00)
                    Local3 = S006 (0x10, 0x0103, Zero)
                    S006 (0x11, 0x0103, (Local3 & 0xFFFFFFFC))
                    Sleep (0x0BB8)
                    ECG1 = 0x50
                    ECGM = 0x43
                    While ((ECGM != Zero))
                    {
                        Sleep (0x0A)
                    }

                    Local0 = Zero
                    Local0 = ((ECG2 << 0x08) | ECG3) /* \ECG3 */
                    If ((Local0 != Zero))
                    {
                        Local2 = (0x01C9C380 / Local0)
                    }
                    Else
                    {
                        Local2 = Zero
                    }

                    S006 (0x11, 0x0120, Local1)
                    S006 (0x11, 0x0103, Local3)
                }
                ElseIf ((Arg0 == 0x02))
                {
                    Local1 = S006 (0x10, 0x0120, Zero)
                    S006 (0x11, 0x0120, 0xFF00)
                    Local3 = S006 (0x10, 0x0103, Zero)
                    S006 (0x11, 0x0103, (Local3 & 0xFFFFFFFC))
                    Sleep (0x0BB8)
                    Local2 = S006 (0x10, 0x0151, Zero)
                    Local2 &= 0xFFFF
                    If ((Local2 != Zero))
                    {
                        Local2 = (0x01C9C380 / Local2)
                    }
                    Else
                    {
                        Local2 = Zero
                    }

                    S006 (0x11, 0x0120, Local1)
                    S006 (0x11, 0x0103, Local3)
                }
                Else
                {
                    If ((Arg0 == 0x0100))
                    {
                        Local2 = PDAT /* \PDAT */
                    }

                    If ((Arg0 == 0x0200))
                    {
                        Local2 = S006 (0x10, 0x0153, Zero)
                        Local2 &= 0xFF
                    }
                }

                Return (Local2)
            }

            Method (TMRR, 1, NotSerialized)
            {
                S006 (0x11, 0x0104, (Arg0 << 0x08))
                Local1 = Zero
                While (((S006 (0x10, 0x0100, Zero) & 0x8000) && (Local1 < 0x22)))
                {
                    Sleep (0x1E)
                    Local1++
                }

                Local2 = S006 (0x10, 0x0104, Zero)
                Local1 = Zero
                While (((S006 (0x10, 0x0100, Zero) & 0x8000) && (Local1 < 0x22)))
                {
                    Sleep (0x1E)
                    Local1++
                }

                Return (Local2)
            }

            Method (TMRW, 2, NotSerialized)
            {
                S006 (0x11, 0x0105, ((Arg0 << 0x08) | (Arg1 & 0xFF)
                    ))
                Local1 = Zero
                While (((S006 (0x10, 0x0100, Zero) & 0x8000) && (Local1 < 0x22)))
                {
                    Sleep (0x1E)
                    Local1++
                }
            }

            Method (S00A, 3, NotSerialized)
            {
                Local0 = 0x80000000
                Local1 = Arg0
                If ((AUCS == Zero))
                {
                    Return (Local0)
                }

                If ((Arg0 == Zero))
                {
                    Local0 = One
                    Local0 |= 0x06
                }
                ElseIf (((Arg0 == One) | (Arg0 == 0x02)))
                {
                    Arg1 <<= 0x08
                    Local1 |= Arg1
                    Local0 = FSMI (0x88, Local1, Zero)
                }

                Return (Local0)
            }

            Method (S013, 3, NotSerialized)
            {
                Name (_T_1, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Name (_T_0, Zero)  // _T_x: Emitted by ASL Compiler, x=0-9, A-Z
                Local0 = 0x80000000
                _T_0 = Arg0
                If ((_T_0 == Zero))
                {
                    Local0 = One
                }
                ElseIf ((_T_0 == One))
                {
                    Local0 = Zero
                    _T_1 = Arg1
                    If ((_T_1 == Zero))
                    {
                        If (HYBT)
                        {
                            Local0 |= One
                        }
                    }
                    ElseIf ((_T_1 == One))
                    {
                        If ((Arg2 & One))
                        {
                            HYBT = One
                        }
                        Else
                        {
                            HYBT = Zero
                        }
                    }
                }

                Return (Local0)
            }
        }

        Device (AC)
        {
            Name (_HID, "ACPI0003" /* Power Source Device */)  // _HID: Hardware ID
            Scope (\)
            {
                Name (ACPS, Ones)
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                ACPS = ACPW /* \ACPW */
                PWRS = ACPW /* \ACPW */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }

            Method (_PSR, 0, NotSerialized)  // _PSR: Power Source
            {
                _INI ()
                If (ACPW)
                {
                    Return (One)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                _SB
            })
            Method (ACHK, 0, NotSerialized)
            {
                Local0 = ACPW /* \ACPW */
                If ((Local0 != ACPS))
                {
                    Sleep (0x28)
                    Notify (AC, 0x80) // Status Change
                    PWRS = ACPW /* \ACPW */
                    PNOT (One)
                    ACPS = Local0
                }
            }
        }

        Name (BIDT, Buffer (0x10)
        {
            /* 0000 */  0x00, 0x01, 0x02, 0x03, 0x00, 0x00, 0x00, 0x00,  // ........
            /* 0008 */  0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x05, 0x06   // ........
        })
        Name (BMNT, Package (0x07)
        {
            "CP345705", 
            "CP345713", 
            "CP345721", 
            "CP345729", 
            "CP186215 / CP186216", 
            "CP245392", 
            "CP144820 / CP144821"
        })
        Name (BMST, Package (0x07)
        {
            "CP345705", 
            "CP345713", 
            "CP345721", 
            "CP345729", 
            "CP245376", 
            "CP245392", 
            "CP245408"
        })
        Device (CMB1)
        {
            Name (_HID, EisaId ("PNP0C0A") /* Control Method Battery */)  // _HID: Hardware ID
            Name (_UID, One)  // _UID: Unique ID
            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                _SB
            })
            Name (BUFF, Buffer (0x0C){})
            Name (BUF2, Buffer (0x13){})
            Scope (\)
            {
                Name (B1PS, Ones)
                Name (B1RS, Ones)
                Name (B1CS, Ones)
                Name (B1LS, Ones)
                Name (B1IS, Ones)
                Name (BIF1, Package (0x0D)
                {
                    One, 
                    Zero, 
                    Zero, 
                    One, 
                    Zero, 
                    Zero, 
                    Zero, 
                    One, 
                    One, 
                    "", 
                    "1", 
                    "LION", 
                    "Fujitsu"
                })
                Name (BST1, Package (0x04){})
            }

            Method (MKWD, 2, NotSerialized)
            {
                If ((Arg1 & 0x80))
                {
                    Local0 = (0xFFFF0000 | Arg0)
                    Local0 |= (Arg1 << 0x08)
                    Local0 = (Zero - Local0)
                }
                Else
                {
                    Local0 = Arg0
                    Local0 |= (Arg1 << 0x08)
                }

                Return (Local0)
            }

            Method (MBCD, 3, NotSerialized)
            {
                CreateByteField (Arg1, Arg2, BBF1)
                CreateByteField (Arg1, (Arg2 + One), BBF2)
                BBF1 = (0x30 + (Arg0 >> 0x04))
                BBF2 = (0x30 + (Arg0 & 0x0F))
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                B1PS = B1P /* \B1P_ */
                B1RS = B1CP /* \B1CP */
                B1CS = B1C /* \B1C_ */
                B1LS = MKWD (B1LL, B1LH)
                B1IS = B1ID /* \B1ID */
            }

            Method (_BIF, 0, NotSerialized)  // _BIF: Battery Information
            {
                Local5 = B1NO /* \B1NO */
                CreateByteField (BIDT, B1ID, B1IX)
                BIF1 [One] = MKWD (B1DL, B1DH)
                BIF1 [0x02] = MKWD (B1LL, B1LH)
                If (((B1DV & 0xF0) == Zero))
                {
                    BIF1 [0x04] = (((B1DV & 0x0F) + 0x02
                        ) * 0x0E10)
                }

                If (((B1DV & 0xF0) == 0x10))
                {
                    BIF1 [0x04] = (((B1DV & 0x0F) + 0x02
                        ) * 0x0EA6)
                }

                If (((B1DV & 0xF0) == 0x20))
                {
                    BIF1 [0x04] = (((B1DV & 0x0F) + 0x02
                        ) * 0x0E74)
                }

                Divide ((0x7C * DerefOf (BIF1 [One])), 0x03E8, Local0, 
                    BIF1 [0x05])
                If ((BIFL == 0xFF))
                {
                    Local1 = 0x0A
                }
                Else
                {
                    Local1 = BIFL /* \BIFL */
                }

                Divide ((((Local1 * 0x0A) + 0x04) * DerefOf (BIF1 [
                    One])), 0x03E8, Local0, BIF1 [0x06])
                If (Local5)
                {
                    BUFF = DerefOf (BMST [B1IX])
                    Local0 = 0x07
                    Local2 = Local5
                    While ((Local2 && (Local0 >= 0x02)))
                    {
                        Local1 = (DerefOf (BUFF [Local0]) - 0x30)
                        Divide ((Local1 + Local2), 0x0A, Local1, Local2)
                        BUFF [Local0] = (Local1 + 0x30)
                        Local0--
                    }

                    BIF1 [0x09] = BUFF /* \_SB_.CMB1.BUFF */
                }
                Else
                {
                    BIF1 [0x09] = DerefOf (BMNT [B1IX])
                }

                BUF2 [Zero] = 0x31
                BUF2 [One] = Zero
                ^^FEXT.FUNC (0x80001006, 0x21, One, Zero)
                BIF1 [0x0A] = BUF2 /* \_SB_.CMB1.BUF2 */
                B1PS = B1P /* \B1P_ */
                B1LS = MKWD (B1LL, B1LH)
                B1IS = B1ID /* \B1ID */
                Return (BIF1) /* \BIF1 */
            }

            Method (_BST, 0, NotSerialized)  // _BST: Battery Status
            {
                B1RS = B1CP /* \B1CP */
                B1CS = B1C /* \B1C_ */
                Local0 = Zero
                If (B1P)
                {
                    If (B1C)
                    {
                        Local0 |= 0x02
                    }
                    ElseIf (!ACPS)
                    {
                        Local0 |= One
                    }

                    If ((B1CP <= One))
                    {
                        Local0 |= 0x04
                    }
                }

                Local1 = MKWD (B1CL, B1CH)
                If ((OSYS >= 0x07D6))
                {
                    Local2 = ((B1CP * MKWD (B1LL, B1LH)) + 0x32)
                    Local2 /= 0x64
                }
                Else
                {
                    Divide ((B1CP * MKWD (B1LL, B1LH)), 0x03E8, Local4, Local2)
                    If (Local4)
                    {
                        Local2++
                    }

                    Local2 *= 0x0A
                }

                Local3 = MKWD (B1VL, B1VH)
                If ((Local2 <= ((DerefOf (BIF1 [0x02]) / 0x64
                    ) * 0x02)))
                {
                    If ((Local2 != Zero))
                    {
                        Local2 = ((DerefOf (BIF1 [0x02]) / 0x64) * 0x02
                            )
                    }
                }

                BST1 [Zero] = Local0
                BST1 [One] = Local1
                BST1 [0x02] = Local2
                BST1 [0x03] = Local3
                Return (BST1) /* \BST1 */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (B1P)
                {
                    Return (0x1F)
                }

                Return (0x0F)
            }

            Method (BCHK, 0, NotSerialized)
            {
                If ((B1P != B1PS))
                {
                    Notify (CMB1, 0x81) // Information Change
                    B1PS = B1P /* \B1P_ */
                }

                If ((B1ID != B1IS))
                {
                    Notify (CMB1, 0x81) // Information Change
                    B1IS = B1ID /* \B1ID */
                }

                If (B1PS)
                {
                    Local0 = MKWD (B1LL, B1LH)
                    If ((Local0 != B1LS))
                    {
                        Notify (CMB1, 0x81) // Information Change
                    }

                    If (((B1C != B1CS) || (B1CP != B1RS)))
                    {
                        Notify (CMB1, 0x80) // Status Change
                    }

                    B1LS = Local0
                    B1CS = B1C /* \B1C_ */
                    B1RS = B1CP /* \B1CP */
                }
            }

            Method (EBIF, 0, NotSerialized)
            {
                If (ECOK)
                {
                    ECB1 = Zero
                    ECBM = One
                    Local1 = Zero
                    While ((ECBM && (Local1 < 0x64)))
                    {
                        Sleep (One)
                        Local1++
                    }

                    If ((Local1 < 0x64))
                    {
                        If (ECB1)
                        {
                            MBCD (ECB2, BUF2, Zero)
                            BUF2 [0x02] = ECB3 /* \ECB3 */
                            BUF2 [0x03] = 0x2D
                            BUF2 [0x04] = ECB4 /* \ECB4 */
                            MBCD (ECB5, BUF2, 0x05)
                            MBCD (ECB6, BUF2, 0x07)
                            MBCD (ECB7, BUF2, 0x09)
                            MBCD (ECB8, BUF2, 0x0B)
                            MBCD (ECB9, BUF2, 0x0D)
                            MBCD (ECBA, BUF2, 0x0F)
                            BUF2 [0x11] = ECBB /* \ECBB */
                            BUF2 [0x12] = Zero
                            ECB1 = Zero
                            ECBM = 0x03
                            Local1 = Zero
                            While ((ECBM && (Local1 < 0x64)))
                            {
                                Sleep (One)
                                Local1++
                            }

                            If ((Local1 < 0x64))
                            {
                                BUFF [Zero] = 0x43
                                BUFF [One] = 0x50
                                MBCD (ECB1, BUFF, 0x02)
                                MBCD (ECB2, BUFF, 0x04)
                                MBCD (ECB3, BUFF, 0x06)
                                BUFF [0x08] = 0x2D
                                MBCD (ECB4, BUFF, 0x09)
                                BUFF [0x0B] = Zero
                                BIF1 [0x09] = BUFF /* \_SB_.CMB1.BUFF */
                            }
                        }
                    }
                }
            }
        }

        Device (CMB2)
        {
            Name (_HID, EisaId ("PNP0C0A") /* Control Method Battery */)  // _HID: Hardware ID
            Name (_UID, 0x02)  // _UID: Unique ID
            Name (_PCL, Package (0x01)  // _PCL: Power Consumer List
            {
                _SB
            })
            Name (BUFF, Buffer (0x0C){})
            Name (BUF2, Buffer (0x13){})
            Scope (\)
            {
                Name (B2PS, Ones)
                Name (B2RS, Ones)
                Name (B2CS, Ones)
                Name (B2LS, Ones)
                Name (B2IS, Ones)
                Name (BIF2, Package (0x0D)
                {
                    One, 
                    Zero, 
                    Zero, 
                    One, 
                    Zero, 
                    Zero, 
                    Zero, 
                    One, 
                    One, 
                    "", 
                    "2", 
                    "LION", 
                    "Fujitsu"
                })
                Name (BST2, Package (0x04){})
            }

            Method (MKWD, 2, NotSerialized)
            {
                If ((Arg1 & 0x80))
                {
                    Local0 = (0xFFFF0000 | Arg0)
                    Local0 |= (Arg1 << 0x08)
                    Local0 = (Zero - Local0)
                }
                Else
                {
                    Local0 = Arg0
                    Local0 |= (Arg1 << 0x08)
                }

                Return (Local0)
            }

            Method (MBCD, 3, NotSerialized)
            {
                CreateByteField (Arg1, Arg2, BBF1)
                CreateByteField (Arg1, (Arg2 + One), BBF2)
                BBF1 = (0x30 + (Arg0 >> 0x04))
                BBF2 = (0x30 + (Arg0 & 0x0F))
            }

            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                B2PS = B2P /* \B2P_ */
                B2RS = B2CP /* \B2CP */
                B2CS = B2C /* \B2C_ */
                B2LS = MKWD (B2LL, B2LH)
                B2IS = B2ID /* \B2ID */
            }

            Method (_BIF, 0, NotSerialized)  // _BIF: Battery Information
            {
                Local5 = B2NO /* \B2NO */
                CreateByteField (BIDT, B2ID, B2IX)
                BIF2 [One] = MKWD (B2DL, B2DH)
                BIF2 [0x02] = MKWD (B2LL, B2LH)
                If (((B2DV & 0xF0) == Zero))
                {
                    BIF2 [0x04] = (((B2DV & 0x0F) + 0x02
                        ) * 0x0E10)
                }

                If (((B2DV & 0xF0) == 0x10))
                {
                    BIF2 [0x04] = (((B2DV & 0x0F) + 0x02
                        ) * 0x0EA6)
                }

                If (((B2DV & 0xF0) == 0x20))
                {
                    BIF2 [0x04] = (((B2DV & 0x0F) + 0x02
                        ) * 0x0E74)
                }

                Divide ((0x7C * DerefOf (BIF2 [One])), 0x03E8, Local0, 
                    BIF2 [0x05])
                If ((BIFL == 0xFF))
                {
                    Local1 = 0x0A
                }
                Else
                {
                    Local1 = BIFL /* \BIFL */
                }

                Divide ((((Local1 * 0x0A) + 0x04) * DerefOf (BIF2 [
                    One])), 0x03E8, Local0, BIF2 [0x06])
                If (Local5)
                {
                    BUFF = DerefOf (BMST [B2IX])
                    Local0 = 0x07
                    Local2 = Local5
                    While ((Local2 && (Local0 >= 0x02)))
                    {
                        Local1 = (DerefOf (BUFF [Local0]) - 0x30)
                        Divide ((Local1 + Local2), 0x0A, Local1, Local2)
                        BUFF [Local0] = (Local1 + 0x30)
                        Local0--
                    }

                    BIF2 [0x09] = BUFF /* \_SB_.CMB2.BUFF */
                }
                Else
                {
                    BIF2 [0x09] = DerefOf (BMNT [B2IX])
                }

                BUF2 [Zero] = 0x31
                BUF2 [One] = Zero
                ^^FEXT.FUNC (0x80001006, 0x21, 0x02, Zero)
                BIF2 [0x0A] = BUF2 /* \_SB_.CMB2.BUF2 */
                B2PS = B2P /* \B2P_ */
                B2LS = MKWD (B2LL, B2LH)
                B2IS = B2ID /* \B2ID */
                Return (BIF2) /* \BIF2 */
            }

            Method (_BST, 0, NotSerialized)  // _BST: Battery Status
            {
                B2RS = B2CP /* \B2CP */
                B2CS = B2C /* \B2C_ */
                Local0 = Zero
                If (B2P)
                {
                    If (B2C)
                    {
                        Local0 |= 0x02
                    }
                    ElseIf (!ACPS)
                    {
                        Local0 |= One
                    }

                    If ((B2CP <= One))
                    {
                        Local0 |= 0x04
                    }
                }

                Local1 = MKWD (B2CL, B2CH)
                If ((OSYS >= 0x07D6))
                {
                    Local2 = ((B2CP * MKWD (B2LL, B2LH)) + 0x32)
                    Local2 /= 0x64
                }
                Else
                {
                    Divide ((B2CP * MKWD (B2LL, B2LH)), 0x03E8, Local4, Local2)
                    If (Local4)
                    {
                        Local2++
                    }

                    Local2 *= 0x0A
                }

                Local3 = MKWD (B2VL, B2VH)
                BST2 [Zero] = Local0
                BST2 [One] = Local1
                BST2 [0x02] = Local2
                BST2 [0x03] = Local3
                Return (BST2) /* \BST2 */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((SISC == One))
                {
                    If (B2P)
                    {
                        Return (0x1F)
                    }

                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (BCHK, 0, NotSerialized)
            {
                If ((SISC == One))
                {
                    If ((B2P != B2PS))
                    {
                        Notify (CMB2, 0x81) // Information Change
                        B2PS = B2P /* \B2P_ */
                    }

                    If ((B2ID != B2IS))
                    {
                        Notify (CMB2, 0x81) // Information Change
                        B2IS = B2ID /* \B2ID */
                    }

                    If (B2PS)
                    {
                        Local0 = MKWD (B2LL, B2LH)
                        If ((Local0 != B2LS))
                        {
                            Notify (CMB2, 0x81) // Information Change
                        }

                        If (((B2C != B2CS) || (B2CP != B2RS)))
                        {
                            Notify (CMB2, 0x80) // Status Change
                        }

                        B2LS = Local0
                        B2CS = B2C /* \B2C_ */
                        B2RS = B2CP /* \B2CP */
                    }
                }
            }

            Method (EBIF, 0, NotSerialized)
            {
                If ((SISC == One))
                {
                    If (ECOK)
                    {
                        ECB1 = Zero
                        ECBM = 0x02
                        Local1 = Zero
                        While ((ECBM && (Local1 < 0x64)))
                        {
                            Sleep (One)
                            Local1++
                        }

                        If ((Local1 < 0x64))
                        {
                            If (ECB1)
                            {
                                MBCD (ECB2, BUF2, Zero)
                                BUF2 [0x02] = ECB3 /* \ECB3 */
                                BUF2 [0x03] = 0x2D
                                BUF2 [0x04] = ECB4 /* \ECB4 */
                                MBCD (ECB5, BUF2, 0x05)
                                MBCD (ECB6, BUF2, 0x07)
                                MBCD (ECB7, BUF2, 0x09)
                                MBCD (ECB8, BUF2, 0x0B)
                                MBCD (ECB9, BUF2, 0x0D)
                                MBCD (ECBA, BUF2, 0x0F)
                                BUF2 [0x11] = ECBB /* \ECBB */
                                BUF2 [0x12] = Zero
                                ECB1 = Zero
                                ECBM = 0x04
                                Local1 = Zero
                                While ((ECBM && (Local1 < 0x64)))
                                {
                                    Sleep (One)
                                    Local1++
                                }

                                If ((Local1 < 0x64))
                                {
                                    BUFF [Zero] = 0x43
                                    BUFF [One] = 0x50
                                    MBCD (ECB1, BUFF, 0x02)
                                    MBCD (ECB2, BUFF, 0x04)
                                    MBCD (ECB3, BUFF, 0x06)
                                    BUFF [0x08] = 0x2D
                                    MBCD (ECB4, BUFF, 0x09)
                                    BUFF [0x0B] = Zero
                                    BIF2 [0x09] = BUFF /* \_SB_.CMB2.BUFF */
                                }
                            }
                        }
                    }
                }
            }
        }

        Device (LID)
        {
            Name (_HID, EisaId ("PNP0C0D") /* Lid Device */)  // _HID: Hardware ID
            Method (_LID, 0, NotSerialized)  // _LID: Lid Status
            {
                If (LLVL)
                {
                    Return (Zero)
                }
                Else
                {
                    Return (One)
                }
            }

            Name (_PRW, Package (0x02)  // _PRW: Power Resources for Wake
            {
                0x1D, 
                0x04
            })
            Method (_PSW, 1, NotSerialized)  // _PSW: Power State Wake
            {
                Noop
            }
        }

        Device (PWRB)
        {
            Name (_HID, EisaId ("PNP0C0C") /* Power Button Device */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (0x0F)
            }
        }

        Device (SLPB)
        {
            Name (_HID, EisaId ("PNP0C0E") /* Sleep Button Device */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (FTSM)
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }
        }

        Device (ALS)
        {
            Name (_HID, "ACPI0008" /* Ambient Light Sensor Device */)  // _HID: Hardware ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If ((AMBE && (OSYS >= 0x07D9)))
                {
                    Return (0x0F)
                }
                Else
                {
                    Return (Zero)
                }
            }

            Method (_ALI, 0, NotSerialized)  // _ALI: Ambient Light Illuminance
            {
                Local0 = ((AMBH << 0x08) | AMBL) /* \AMBL */
                Local0 = ((Local0 * 0xB3) / 0x64)
                Return (Local0)
            }
        }

        Scope (ALS)
        {
            Name (_ALR, Package (0x05)  // _ALR: Ambient Light Response
            {
                Package (0x02)
                {
                    0x46, 
                    Zero
                }, 

                Package (0x02)
                {
                    0x49, 
                    0x0A
                }, 

                Package (0x02)
                {
                    0x54, 
                    0x50
                }, 

                Package (0x02)
                {
                    0x64, 
                    0x012C
                }, 

                Package (0x02)
                {
                    0x96, 
                    0x03E8
                }
            })
        }
    }

    Name (ZPOF, Zero)
    Scope (_GPE)
    {
        Method (_L11, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            \_SB.PCI0.GFX0.PHTK ()
            If ((OSYS >= 0x07DC))
            {
                RFHF = 0x80
            }

            If ((\_SB.PCI0.GFX0.LCD._DCS () == 0x1F))
            {
                LCDA = One
            }
            Else
            {
                LCDA = Zero
            }

            FSMI (0x89, Zero, Zero)
            \_SB.PCI0.GFX0.AHTK ()
            If (BSWF)
            {
                If ((OSYS >= 0x07D6))
                {
                    \_SB.PCI0.GFX0.LCD.BLNF ()
                }
                Else
                {
                    Name (BLTS, Zero)
                    BLTS = (\_SB.PCI0.LPCB.FJEX.GBLS () & 0xFF)
                    If ((BSWF == One))
                    {
                        If ((BLTS > Zero))
                        {
                            BLTS--
                        }
                    }

                    If ((BSWF == 0x02))
                    {
                        If ((BLTS < (BLLM - One)))
                        {
                            BLTS++
                        }
                    }

                    AHKF |= One
                    \_SB.PCI0.LPCB.FJEX.SBLL (BLTS)
                    BSWF = Zero
                }
            }

            If (RFHF)
            {
                WSEF = One
                Notify (\_SB.FEXT, 0x80) // Status Change
                If ((OSYS < 0x07DC))
                {
                    \_SB.PCI0.LPCB.RFCN ((RFHF >> One))
                }

                RFHF = Zero
            }

            If (AHKF)
            {
                Notify (\_SB.PCI0.LPCB.FJEX, 0x80) // Status Change
            }

            If (IRBF)
            {
                If ((IRBC == 0xFD00))
                {
                    GINT = One
                }
                ElseIf ((IRBC == 0xFA00))
                {
                    If ((IANF == One))
                    {
                        CANF = One
                    }
                    Else
                    {
                        Notify (\_SB.ALS, 0x80) // Status Change
                    }
                }
                Else
                {
                    \_SB.FEXT.SIRB (IRBC)
                }

                Notify (\_SB.FEXT, 0x80) // Status Change
                IRBF = Zero
            }
        }

        Method (_L12, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If (PWBP)
            {
                If (PWBS)
                {
                    \_SB.FEXT.FUNC (0x1006, 0x20, 0x00013ACA, Zero)
                    QKBE = One
                    Notify (\_SB.FEXT, 0x80) // Status Change
                    Notify (\_SB.PWRB, 0x80) // Status Change
                }
            }

            \_SB.AC.ACHK ()
            \_SB.CMB1.BCHK ()
            \_SB.CMB2.BCHK ()
            \_SB.PCI0.LPCB.TCTR ()
        }

        Method (_L02, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            GPEC = Zero
            If ((HWPM && CC6F))
            {
                CC6F = Zero
                PNOT (One)
            }

            If (IANF)
            {
                Sleep (0x0FA0)
            }

            If (IANF)
            {
                Notify (\_SB.ALS, 0x80) // Status Change
            }

            IANF = Zero
            CANF = Zero
            If (BAYF)
            {
                Sleep (0x1F40)
                BAYF = Zero
                \_SB.PCI0.SAT0.BPCL ()
            }
        }

        Method (_L06, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If ((\_SB.PCI0.GFX0.GSSE && !GSMI))
            {
                \_SB.PCI0.GFX0.GSCI ()
            }
        }

        Method (_L09, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Notify (\_SB.PCI0.P0P2, 0x02) // Device Wake
            Notify (\_SB.PCI0.P0P2.PEGP, 0x02) // Device Wake
            Notify (\_SB.PCI0.PCE1, 0x02) // Device Wake
            Notify (\_SB.PCI0.PCE2, 0x02) // Device Wake
            Notify (\_SB.PCI0.PCE7, 0x02) // Device Wake
        }

        Method (_L0D, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If (\_SB.PCI0.EHC1.PMES)
            {
                \_SB.PCI0.EHC1.PMES = One
                Notify (\_SB.PCI0.EHC1, 0x02) // Device Wake
            }

            If (\_SB.PCI0.EHC2.PMES)
            {
                \_SB.PCI0.EHC2.PMES = One
                Notify (\_SB.PCI0.EHC2, 0x02) // Device Wake
            }

            Notify (\_SB.PCI0.HDEF, 0x02) // Device Wake
            Notify (\_SB.PCI0.GLAN, 0x02) // Device Wake
        }

        Method (_L1D, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            Sleep (0xFA)
            LIDF = One
            Notify (\_SB.FEXT, 0x80) // Status Change
            If (!SKPF)
            {
                LLV2 = LLVL /* \LLVL */
                \_SB.PCI0.GFX0.GLID ((LLVL ^ One))
                LCDS = LLVL /* \LLVL */
                Notify (\_SB.LID, 0x80) // Status Change
                Sleep (0x07D0)
                While ((LLVL != LLV2))
                {
                    LLV2 = LLVL /* \LLVL */
                    \_SB.PCI0.GFX0.GLID ((LLVL ^ One))
                    LCDS = LLVL /* \LLVL */
                    Notify (\_SB.LID, 0x80) // Status Change
                    Sleep (0x07D0)
                }
            }

            SKPF = Zero
            LPOL = LLVL /* \LLVL */
            Notify (\_SB.LID, 0x80) // Status Change
        }

        Method (_L18, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            \_SB.PCI0.SAT0.BPCL ()
        }

        Method (_L14, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            \_SB.PCI0.LPCB.BPRO ()
        }

        Method (_L13, 0, NotSerialized)  // _Lxx: Level-Triggered GPE, xx=0x00-0xFF
        {
            If ((ODEF && ZPOD))
            {
                If (!DPCS)
                {
                    If (!BY1C)
                    {
                        If (!ZPOC)
                        {
                            ZPOC = One
                            BPIR = Zero
                            Sleep (0x46)
                            ZPOF = One
                            Local0 = Zero
                            While ((ZPOF && (Local0 < 0x04)))
                            {
                                Notify (\_SB.PCI0.SAT0, 0x82) // Device-Specific Change
                                Sleep (0x01F4)
                                Local0++
                            }
                        }
                    }
                }
            }
        }
    }

    Scope (\)
    {
        Name (ASTT, Zero)
    }

    Name (_S0, Package (0x03)  // _S0_: S0 System State
    {
        Zero, 
        Zero, 
        Zero
    })
    Name (_S3, Package (0x03)  // _S3_: S3 System State
    {
        0x05, 
        0x05, 
        Zero
    })
    Name (_S4, Package (0x03)  // _S4_: S4 System State
    {
        0x06, 
        0x06, 
        Zero
    })
    Name (_S5, Package (0x03)  // _S5_: S5 System State
    {
        0x07, 
        0x07, 
        Zero
    })
    Method (_PTS, 1, NotSerialized)  // _PTS: Prepare To Sleep
    {
        PO80 = (0xDD + Arg0)
        If (((Arg0 >= One) && (Arg0 <= 0x04)))
        {
            If (!CPBL)
            {
                \_SB.PCI0.SAT0.EPTS ()
            }

            WICN = Zero
        }

        WAPB = Zero
        ASTT = Zero
        \_SB.PCI0.LPCB.TPTS ()
        PO80 = (0xE0 + Arg0)
    }

    Method (_WAK, 1, NotSerialized)  // _WAK: Wake
    {
        PO80 = (0xEE + Arg0)
        If (((Arg0 == 0x03) || (Arg0 == 0x04)))
        {
            \_SB.PCI0.XHC.XWAK ()
        }

        FC6F = Zero
        HWPC = Zero
        If (IANF)
        {
            GPEC = One
        }

        If ((LCDS != LLVL))
        {
            If (LVST)
            {
                SKPF = One
            }

            If (\_SB.PCI0.GFX0.GLID ((LLVL ^ One)))
            {
                \_SB.PCI0.GFX0.CLID |= 0x80000000
            }

            Notify (\_SB.LID, 0x80) // Status Change
            LCDS = LLVL /* \LLVL */
        }

        If ((((Arg0 == 0x03) && (BAVG <= DCOL)) && !ACPW))
        {
            ASTT = One
        }

        \_SB.PCI0.LPCB.TWAK (Arg0)
        PNOT (Zero)
        \_SB.PCI0.LPCB.AINI ()
        \_SB.FEXT._INI ()
        If (WAPB)
        {
            Notify (\_SB.PWRB, 0x02) // Device Wake
        }

        If (PBST)
        {
            Notify (\_SB.PWRB, 0x02) // Device Wake
        }

        If ((Arg0 == 0x04))
        {
            \_SB.FEXT.FUNC (0x1002, 0x03, Ones, WBTN)
        }

        If ((OSYS >= 0x07DC))
        {
            If ((Arg0 == 0x04))
            {
                \_SB.PCI0.LPCB.RFCN (One)
            }
        }

        If (((Arg0 >= One) && (Arg0 <= 0x04)))
        {
            If (!CPBL)
            {
                SSTA = Arg0
                \_SB.PCI0.SAT0.EWAK ()
            }

            If (CondRefOf (AWAK))
            {
                AWAK ()
            }
        }

        If ((OSYS < 0x07D6))
        {
            \_SB.CMB1.BCHK ()
            \_SB.CMB2.BCHK ()
        }

        If ((Arg0 == 0x03))
        {
            If ((OWET == One))
            {
                Notify (\_SB.PWRB, 0x02) // Device Wake
            }
        }

        PO80 = (0xF0 + Arg0)
        Return (Package (0x02)
        {
            Zero, 
            Zero
        })
    }

    Scope (_SB.FEXT)
    {
        Method (LINI, 0, NotSerialized)
        {
            If (SISA)
            {
                If (ECOF)
                {
                    LEDI = 0x00014000
                }
                Else
                {
                    LEDI = 0x4000
                }
            }
            Else
            {
                LEDI = Zero
            }

            LEDI |= 0x00020000
        }
    }

    Scope (\)
    {
        Field (\_SB.PCI0.LPCB.OGIO, ByteAcc, NoLock, Preserve)
        {
            Offset (0x0C), 
                ,   4, 
            BYPR,   1, 
                ,   1, 
            RFSW,   1, 
            Offset (0x0D), 
            BY1C,   1, 
                ,   1, 
            DKCD,   1, 
            Offset (0x0E), 
            LMSL,   1, 
                ,   8, 
            BLON,   1, 
                ,   1, 
            MC0O,   1, 
            Offset (0x2C), 
                ,   4, 
            BYPL,   1, 
                ,   1, 
            WSPL,   1, 
            Offset (0x2D), 
            BPOL,   1, 
                ,   1, 
            DKIV,   1, 
            Offset (0x38), 
                ,   10, 
            MC0R,   1, 
            MC1O,   1, 
                ,   5, 
            USBS,   1, 
                ,   9, 
            BY1O,   1, 
            Offset (0x48), 
                ,   4, 
            ZPOC,   1, 
                ,   5, 
            DKON,   1
        }
    }
}

