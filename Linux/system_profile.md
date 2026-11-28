# System Hardware & OS Profile

| Component | Specification |
| :--- | :--- |
| **CPU Model Name & Cores** | Apple M5 |
| **Total RAM & Available RAM** | 16 GB Total / 15 GB Available |
| **Primary Storage Size & Type** | 460 GB Apple SSD |
| **Operating System & Kernel Version** | macOS 26.6 / Darwin Kernel 25.6.0 |

---

## Binary Number Representation

### 1. Decimal 75 to Binary (Repeated Division by 2)
* 75 / 2 = 37 remainder **1** (LSB)
* 37 / 2 = 18 remainder **1**
* 18 / 2 = 9 remainder **0**
* 9 / 2 = 4 remainder **1**
* 4 / 2 = 2 remainder **0**
* 2 / 2 = 1 remainder **0**
* 1 / 2 = 0 remainder **1** (MSB)

Reading remainders bottom to top: **75 (base 10) = 1001011 (base 2)**

### 2. Binary 110101 to Decimal (Positional Weight Method)
110101 (base 2) = (1 x 2^5) + (1 x 2^4) + (0 x 2^3) + (1 x 2^2) + (0 x 2^1) + (1 x 2^0)
= (1 x 32) + (1 x 16) + (0 x 8) + (1 x 4) + (0 x 2) + (1 x 1)
= 32 + 16 + 0 + 4 + 0 + 1 = **53 (base 10)**

### 3. Why Computers Use Binary Internally
Computers use binary internally because digital electronic circuits rely on transistors that reliably represent two distinct voltage states—ON (1) and OFF (0)—which minimizes electrical noise and hardware errors.
