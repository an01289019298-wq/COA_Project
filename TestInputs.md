# Test inputs - replace ONLY the INPUT block in Main.asm, rebuild, run.
## T01 — Normal
```asm
    rawReadings       SBYTE -128, -2, 0, 127
    correction        SBYTE 3
    referenceValue    SWORD 10
```
Expected: corrected `-125, 1, 3, 130` | deviations `-135, -9, -7, 120` | total `-31`
## T02 — All zero
```asm
    rawReadings       SBYTE 0, 0, 0, 0
    correction        SBYTE 0
    referenceValue    SWORD 0
```
Expected: corrected `0, 0, 0, 0` | deviations `0, 0, 0, 0` | total `0`
## T03 — Upper boundary
```asm
    rawReadings       SBYTE 127, 127, 127, 127
    correction        SBYTE 127
    referenceValue    SWORD -32768
```
Expected: corrected `254, 254, 254, 254` | deviations `33022, 33022, 33022, 33022` | total `132088`
## T04 — Lower boundary
```asm
    rawReadings       SBYTE -128, -128, -128, -128
    correction        SBYTE -128
    referenceValue    SWORD 32767
```
Expected: corrected `-256, -256, -256, -256` | deviations `-33023, -33023, -33023, -33023` | total `-132092`
## T05 — Negative correction
```asm
    rawReadings       SBYTE 1, 2, 3, 4
    correction        SBYTE -2
    referenceValue    SWORD 0
```
Expected: corrected `-1, 0, 1, 2` | deviations `-1, 0, 1, 2` | total `2`
## T06 — Cancellation
```asm
    rawReadings       SBYTE -4, -2, 2, 4
    correction        SBYTE 0
    referenceValue    SWORD 0
```
Expected: corrected `-4, -2, 2, 4` | deviations `-4, -2, 2, 4` | total `0`
## T07 — Exact reference
```asm
    rawReadings       SBYTE 10, 10, 10, 10
    correction        SBYTE -5
    referenceValue    SWORD 5
```
Expected: corrected `5, 5, 5, 5` | deviations `0, 0, 0, 0` | total `0`
## T08 — Mixed extremes
```asm
    rawReadings       SBYTE 127, -128, 127, -128
    correction        SBYTE 1
    referenceValue    SWORD 0
```
Expected: corrected `128, -127, 128, -127` | deviations `128, -127, 128, -127` | total `2`
