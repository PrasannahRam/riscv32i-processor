# RV32I Instruction Waveform Analysis

This document presents selected instruction tests from the RV32I processor implementation, along with their machine-code encodings and simulation waveforms.

## 1. R-Type Instructions

**Initially storing:** `x1 = -10`, `x2 = 3`

| Instruction | Hex |
|---|---|
| `ADD x3, x1, x2` | `002081B3` |
| `SUB x3, x1, x2` | `402081B3` |
| `SLL x3, x2, x1` | `002091B3` |
| `SLT x3, x1, x2` | `0020A1B3` |
| `AND x3, x1, x2` | `0020F1B3` |

### Waveforms
![instruction fetch](r-type.png)
## 2. I-Type Arithmetic Instructions

**Initial register:** `x1 = -10`

| Instruction | Hex |
|---|---|
| `ADDI x3, x1, 5` | `00508193` |
| `SLTI x3, x1, 0` | `0000A193` |
| `XORI x3, x1, 15` | `00F0C193` |
| `ORI x3, x1, 15` | `00F0E193` |
| `ANDI x3, x1, 15` | `00F0F193` |

### Waveforms
![I-Type](i-type.png)

## 3. Shift Instructions

**Initial register:** `x1 = -10`

| Instruction | Hex |
|---|---|
| `SLLI x3, x1, 2` | `00209193` |
| `SRLI x3, x1, 2` | `0020D193` |
| `SRAI x3, x1, 2` | `4020D193` |

### Waveforms
![Shift Instructions](shift.png)

## 4. Load Instructions

**Memory initialization (little-endian):**

| Address | Byte |
|---|---|
| `0x00–0x03` | `03 00 00 00` |
| `0x04–0x07` | `F6 00 00 00` |
| `0x08–0x0B` | `F6 FF 00 00` |

| Instruction | Hex |
|---|---|
| `LB x3, 4(x0)` | `00400183` |
| `LH x3, 8(x0)` | `00801183` |
| `LW x3, 0(x0)` | `00002183` |
| `LBU x3, 4(x0)` | `00404183` |
| `LHU x3, 8(x0)` | `00805183` |

### Waveforms
![Load Instructions](mem-load.png)

## 5. Store Instructions

**Initial register:** `x1 = 0x12345678`

| Instruction | Hex |
|---|---|
| `SB x1, 12(x0)` | `00100623` |
| `SH x1, 16(x0)` | `00101823` |
| `SW x1, 0(x0)` | `00102023` |

### Waveforms
![store Instructions](mem-store.png)

## 6. Branch Instructions

**Initial registers:** `x1 = -10`, `x2 = 3`  
**Branch offset:** `8 bytes`

| Instruction | Hex |
|---|---|
| `BEQ x1, x1, 8` | `00108463` |
| `BNE x1, x2, 8` | `00209463` |
| `BLT x1, x2, 8` | `0020C463` |
| `BGE x2, x1, 8` | `00115463` |
| `BLTU x2, x1, 8` | `00116463` |

### Waveforms
![branch instructions](branch.png)

## 7. Jump Instructions

| Instruction | Hex |
|---|---|
| `JAL x3, 8` | `008001EF` |
| `JALR x3, 0(x1)` | `000081E7` |

For JALR, initialize `x1 = 0x40` to obtain an aligned jump target.

### Waveforms
![Jump Instructions](jump.png)

## 8. Upper Immediate Instructions

| Instruction | Hex |
|---|---|
| `LUI x3, 0x12345` | `123451B7` |
| `AUIPC x3, 0x1` | `00001197` |

### Waveforms
![Upper Immediate Instructions](upper-imm.png)