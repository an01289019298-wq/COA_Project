; Main.asm - MASM-P01 Sensor Calibration and Deviation Analyzer
; COA Fall 2026 - 32-bit x86 / MASM / Irvine32
; Inputs : rawReadings (SBYTE x4), correction (SBYTE), referenceValue (SWORD)
; Outputs: correctedReadings, deviations (SDWORD x4), totalDeviation (SDWORD)
INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    ; ---------- INPUT  ----------
    rawReadings       SBYTE -128, -2, 0, 127
    correction        SBYTE 3
    referenceValue    SWORD 10

    ; ---------- RESULTS ----------
    correctedReadings SDWORD 4 DUP(0)
    deviations        SDWORD 4 DUP(0)
    totalDeviation    SDWORD 0

    ; ---------- OUTPUT LABELS ----------
    titleText         BYTE "SENSOR CALIBRATION AND DEVIATION ANALYZER",0
    lblCorrected      BYTE "Corrected readings: ",0
    lblDeviations     BYTE "Deviations: ",0
    lblTotal          BYTE "Total deviation: ",0

.code
main PROC
    ; ---------------------------------
    ; Stage 1: Initialize registers
    ; ---------------------------------
    movsx ebx,correction            ; EBX = sign-extended calibration correction
    movsx edx,referenceValue        ; EDX = sign-extended reference value
    mov   esi,0                     ; ESI = element index (0..3)
    mov   edi,0                     ; EDI = running total of deviations
    mov   ecx,LENGTHOF rawReadings  ; ECX = 4 iterations

    ; ---------------------------------
    ; Stage 2: Perform core calculations
    ; ---------------------------------
calibrateLoop:
    movsx eax,rawReadings[esi]              ; r(i), sign-extended to 32 bits
    add   eax,ebx                           ; c(i) = r(i) + correction
    mov   correctedReadings[esi*4],eax      ; store corrected reading (SDWORD stride = 4)
    sub   eax,edx                           ; d(i) = c(i) - referenceValue
    mov   deviations[esi*4],eax             ; store deviation
    add   edi,eax                           ; total += d(i)
    inc   esi
    loop  calibrateLoop

    ; ---------------------------------
    ; Stage 3: Complete result storage
    ; ---------------------------------
    mov   totalDeviation,edi

resultsReady:
    nop                                     ; 

    ; ---------------------------------
    ; Stage 4: Display computed results
    ; ---------------------------------
    mov   edx,OFFSET titleText
    call  WriteString
    call  Crlf
    call  Crlf
    COA_PrintArray lblCorrected,correctedReadings,LENGTHOF correctedReadings,TYPE correctedReadings,1,0
    COA_PrintArray lblDeviations,deviations,LENGTHOF deviations,TYPE deviations,1,0
    COA_PrintArray lblTotal,totalDeviation,1,TYPE totalDeviation,1,0
    exit
main ENDP
END main
