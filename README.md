# 🔊 FPGA Digital Modulation System

A Verilog-based **digital communication system** designed on the **Intel DE1-SoC FPGA**, capable of generating **ASK, BPSK, and FSK** signals. This project integrates **hardware and embedded software** using **Qsys (Platform Designer)** and a **Nios II soft processor**, with real-time waveform visualization on a **VGA display**.

---

## ⚙️ Overview

The system implements a modular digital communication architecture that synthesizes and modulates carrier signals using **Direct Digital Synthesis (DDS)** and **Linear Feedback Shift Registers (LFSR)**.  
Uses **Q-SYS to implement C code** to enable **Nios II interrupts** to manage timing and signal generation across multiple clock domains for smooth VGA rendering.

---

## 🧠 Features

- **Multiple Modulation Schemes:** Supports ASK, BPSK, and FSK modes.
- **Custom DDS Implementation:** Generates sinusoidal carriers with programmable frequency and phase.
- **Pseudo-Random Bitstream (PRBS):** LFSR-driven modulation source for realistic communication testing.
- **Nios II Integration:** Interrupt-driven control and user interface.
- **Clock Domain Management:** Safe synchronization between 50 MHz system clock and 200 Hz VGA sampling clock.
- **VGA Output:** Real-time visualization of modulated waveforms.

