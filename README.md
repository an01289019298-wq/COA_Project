# MASM Mini-Project Submission

## Project Information
- Project ID: MASM-P01
- Project title: Sensor Calibration and Deviation Analyzer
- Team number: 6

## Team Members
| Student name | Student ID |
|Amr Mohammed Mohammed|202000619|
|Ahmed Nasr Mohammed |21200885 | 
|Mohammed Adel Amin |212401057 | 
|Khalid Ashraf Elsaid |212401176 | 
|Amr Mohammed Ashor |212401006 | 
|Amr Adel Younis |212400666 | 

## Application Overview
Calibrates four signed 8-bit temperature readings by adding a signed correction, computes each corrected reading's deviation from a 16-bit reference value, and sums the four deviations.

## Implementation Summary
`rawReadings` (SBYTE x4), `correction` (SBYTE) and `referenceValue` (SWORD) are sign-extended with `MOVSX` into 32-bit registers, because a corrected reading can exceed the 8-bit range (e.g. 127+127=254) and deviations reach ±33023. EBX holds the correction, EDX the reference, ESI the element index, EDI the running total and ECX the loop count (`LENGTHOF rawReadings` = 4). Each iteration loads `rawReadings[esi]`, adds the correction, stores it to `correctedReadings[esi*4]` (SDWORD stride 4), subtracts the reference, stores to `deviations[esi*4]`, adds to EDI, then `INC ESI` / `LOOP`. After the loop EDI is stored in `totalDeviation`. Inputs are never modified. Only MOVSX, MOV, ADD, SUB, INC, LOOP are used; no CMP, jumps, shifts or multiplication.

## Build and Execution Instructions
1. Extract Irvine32 to `C:\Irvine` (or copy `Irvine.local.props.example` to `Irvine.local.props` and set `IrvineDir`).
2. Open `MASM-P01.sln` in Visual Studio 2022, select Debug / x86.
3. Build > Rebuild Solution, then Ctrl+F5. Breakpoint at `resultsReady` for debugger evidence.
4. For tests T02-T08, replace the INPUT block using `TestInputs.md`; restore T01 before submitting.

## Testing Summary
- Public tests passed: 8
- Public tests failed: 0
- Known limitations: Inputs are assumed valid and within the specified data types

## AI Assistance Declaration
AI tools were used for technical guidance, troubleshooting the Visual Studio/MASM build configuration, explaining the assembly implementation, and helping verify test outputs and prepare documentation. The team reviewed and remains responsible for the submitted code.

## Team Declaration
All team members confirm that they have reviewed the submitted implementation, understand its computational logic, and can explain and modify it during the project discussion.
