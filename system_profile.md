# System Profile

Collected with `lscpu`, `free -h`, `lsblk` and `uname -a` on my WSL workstation.

| Component | Specification |
|-----------|---------------|
| CPU Model Name | `<<CPU_MODEL>>` |
| CPU Cores | `<<CPU_CORES>>` |
| Total RAM | `<<TOTAL_RAM>>` |
| Available RAM | `<<AVAILABLE_RAM>>` |
| Primary Storage | `<<STORAGE>>` |
| Operating System | `<<OS_NAME>>` |
| Kernel Version | `<<KERNEL>>` |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011**.

Check: 64 + 8 + 2 + 1 = 75.

**75 (decimal) = 1001011 (binary)**

### Binary 110101 to decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Position | 5 | 4 | 3 | 2 | 1 | 0 |
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

**110101 (binary) = 53 (decimal)**

### Why computers use binary

Computers use binary because their circuits have two reliable states, on and off (high and low voltage), which are simple and cheap to build and hard to confuse with noise.
