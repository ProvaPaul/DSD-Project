#  Smart Car Parking System (FPGA-Based)

**Verilog HDL · Basys-3 FPGA · RTL Design · FSM · ALU · Digital System Design**

---

##  Project Description

This project implements a **Smart Car Parking System using FPGA (Basys-3)** designed with **RTL (Register Transfer Level) methodology**. The system monitors parking slots, tracks parking duration, calculates parking cost dynamically, and displays real-time results.

It integrates key digital design concepts such as:

* **Finite State Machine (FSM)**
* **Program Counter (PC)**
* **ALU (Arithmetic Logic Unit)**
* **Register-based Memory**

---

##  Features

###  Parking Monitoring

* Detects car presence using switches
* Real-time slot status tracking
* Displays available (free) slots

###  Time Tracking

* Automatic time counting for parked cars
* Enabled only during active parking state

###  Cost Calculation

* Dynamic cost calculation:

  ```
  cost = time × rate
  ```
* Supports per-minute billing logic

###  Control System (FSM)

* States:

  * IDLE
  * ENTRY
  * COUNT
  * EXIT
  * DISPLAY

###  RTL-Based Design

* Register-based data storage
* Comparator-controlled execution
* Modular architecture

---

##  System Architecture

###  Dataflow

```
Switch → Slot Register → Control Unit (FSM + PC)
                ↓
        Comparator (state == COUNT)
                ↓
        Time Counter → ALU (Cost)
                ↓
            Display Output
```

---

##  Core Modules

```
smart_parking/
│
├── program_counter.v     # Controls execution sequence
├── control_unit.v        # FSM implementation
├── slot_register.v       # Stores parking slot data
├── time_counter.v        # Tracks parking duration
├── cost_calculator.v     # ALU for cost calculation
├── free_slots.v          # Calculates available slots
├── display_register.v    # Holds output data
│
└── top_module.v          # Integrates all modules
```

---

##  System Workflow

```
Reset System
     ↓
Program Counter Starts
     ↓
FSM Determines State
     ↓
Comparator Enables Timer (COUNT state)
     ↓
Time Counter Increments
     ↓
ALU Calculates Cost
     ↓
Display Shows Cost & Free Slots
```

---

##  Working Scenario

###  Car Entry

* Switch ON → slot occupied
* FSM enters COUNT state
* Timer starts

###  Parking Duration

* Time counter increments every clock cycle

###  Car Exit

* Switch OFF → car leaves
* Timer stops
* Cost calculated and displayed

---

##  Technologies Used

| Layer    | Technology    |
| -------- | ------------- |
| Hardware | Basys-3 FPGA  |
| Language | Verilog HDL   |
| Design   | RTL + FSM     |
| Tool     | Xilinx Vivado |

---

##  Example

| Time (min) | Rate | Cost |
| ---------- | ---- | ---- |
| 10         | 2    | 20   |

---

##  Memory Usage

* **Register-based memory**

  * Slot Register
  * Time Counter
  * Display Register

* **ROM (Control Unit)**

  * Stores state transitions

---

##  Future Improvements

* Multi-car tracking using RAM
* Hour-based pricing system
* 7-segment full display integration
* Sensor-based detection (IR sensors)
* IoT dashboard for real-time monitoring

---

##  Authors

* Prova Paul
* Md. Arefin Nahid

---

## 📄 License

Developed as an academic Digital System Design (DSD) project. Free to use for learning and educational purposes.

---
