# FPGA 4-Mode Stopwatch / Timer (Basys3, Verilog)

This project implements a 4-mode stopwatch and countdown timer on the Basys3 FPGA.  
The time is shown on the 4-digit 7-segment display in the format **SS.ss** (seconds plus two decimal digits).

---

## Features

### **Mode selection — `sw[1:0]`**
- **00** – Stopwatch: count up from **00.00**  
- **01** – Stopwatch: count up from **preload**  
- **10** – Timer: count down from **99.99**  
- **11** – Timer: count down from **preload**  

### **Preload seconds (for modes 01 and 11)**
- `sw[5:2]` → ones digit (**0–9**)  
- `sw[9:6]` → tens digit (**0–9**)  

### **Buttons**
- **reset** – loads the starting value for the selected mode  
- **start** – toggles between running and paused  

### Additional
- Decimal point is automatically placed after the seconds digit.

---

## ⚙️ How the Design Works (Short Overview)

### **clkdiv.v**
Creates a slow tick clock (~10 ms) used for time counting.

### **clk_div_display.v**
Generates the fast refresh clock used to rotate between the 4 display digits.

### **top_load_calc.v**
Computes starting seconds (`d1` and `d0`) based on:
- current mode  
- switch preload values  

### **top_counter.v**
Implements the main stopwatch/timer behavior:
- Counts **up** in stopwatch mode  
- Counts **down** in timer mode  
Outputs BCD digits: **x3 x2 . x1 x0**

### **hexto7segment.v**
Converts each BCD digit into a 7-segment display pattern.

### **top_FSM.v**
Drives the digit-multiplexing state machine for the 7-segment display.

### **top_main.v**
Top-level module that connects all components together and maps them to Basys3 hardware pins.

### **Basys3_Master.xdc**
Constraint file that assigns FPGA pins for:
- switches  
- 7-segment display  
- clock  
- buttons  

---

## 🛠️ How to Build and Run (Vivado)

1. Create a new Vivado project for the **Basys3** board.  
2. Add all `.v` source files.  
3. Add `Basys3_Master.xdc` as the constraint file.  
4. Set **top_main** as the top module.  
5. Run synthesis → implementation → generate bitstream.  
6. Program the board through Hardware Manager.

---

## Using the System

1. Select the mode using **sw[1:0]**.  
2. (Optional) Set preload using `sw[9:6]` and `sw[5:2]`.  
3. Press **reset** to load the starting value.  
4. Press **start** to begin or pause the stopwatch/timer.
