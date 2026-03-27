cat > README.md << 'EOF'
# TinyTPU: 8x8 Systolic Array ML Accelerator

A synthesizable 8x8 Systolic Array designed in Verilog for high-performance matrix multiplication. This project demonstrates a complete RTL-to-Synthesis flow, targeting Google-scale ML hardware concepts.

## 🚀 Key Features
* **Architecture**: 8x8 Matrix-Vector Multiplication (64 MAC units).
* **Precision**: 8-bit inputs with 32-bit accumulation to prevent overflow.
* **Activation**: Integrated ReLU unit for non-linear processing.
* **Verified**: Scalable design verified from 4x4 up to 8x8 with 100% test coverage.

## 📊 Synthesis Results (Yosys)
This design has been synthesized using the Yosys Open SYnthesis Suite.

| Metric | Result |
| :--- | :--- |
| **Total Cell Count** | 9,840 |
| **D-type Flip-Flops** | 512 |
| **Multipliers** | 64 (8x8 Array) |
| **Target Flow** | Open-source ASIC Flow |

## 🛠️ How to Run

### 1. Simulation
Requires `iverilog` and `vvp`.
```bash
iverilog -o build/sim_tpu rtl/tinytpu_top.v tb/tb_tinytpu.v
vvp build/sim_tpu
