# Capacitor Charging and Discharging Simulation

MATLAB/Simulink RC Circuit Simulation for Politechnika Krakowska

## ⚡ RC Circuit Simulator

A MATLAB/Simulink project that simulates the charging and discharging behavior of a capacitor in an RC circuit, with theoretical validation and automated analysis.

## 📋 Project Description

This project simulates a complete RC (Resistor-Capacitor) circuit using Simulink and analyzes the results with MATLAB. It demonstrates:

- **Physical simulation** of capacitor charging and discharging phases
- **Theoretical validation** by comparing simulation results with mathematical models
- **Automated data extraction** from Simulink to MATLAB workspace
- **Graphical analysis** with voltage and current curves
- **Post-processing calculations** including stored energy and peak current

## 🎯 Features

- **Realistic Circuit Simulation**: Complete RC circuit with configurable parameters (R, C, V_source)
- **Automatic Switching**: Pulse generator controls charging/discharging phases
- **Comparative Analysis**: Theoretical vs simulated voltage curves overlay
- **Data Extraction**: Programmatic retrieval of simulation results
- **Physical Metrics**: Calculation of stored energy, maximum current, and time constant
- **Clean Visualization**: Separate graphs for voltage and current evolution

## 🛠️ Technologies Used

This project demonstrates the following MATLAB/Simulink concepts:

- **Simulink Modeling**: Circuit components (resistor, capacitor, voltage source, switch)
- **Programmatic Simulation Control**: Using `sim()` function
- **Data Structure Manipulation**: Extracting time and signal values from structures
- **Logical Indexing**: Filtering data based on conditions
- **Vector Operations**: Element-wise calculations with exponential functions
- **Multi-Figure Visualization**: Creating and managing multiple plots
- **Formatted Output**: Using `fprintf()` for clean console display

## 📁 Project Structure

```
.
├── Capacitor_Project.m                          # Main MATLAB script
├── Simulink_Capacitor.slx                       # Simulink model
├── README.md                                    # Documentation
├── Capacitor_Circuit.png                        # Circuit picture
└── GIL Antony Projet Matlab Capacitor...pdf     # Full report
```

## 🚀 Execution

### Prerequisites

- MATLAB R2019b or higher
- Simulink toolbox
- Simscape Electrical (for circuit components)

### Run the project

1. Open MATLAB
2. Navigate to the project folder
3. Run the main script:

```matlab
Capacitor_Project
```

The script will:
1. Clear the workspace and close all figures
2. Define circuit parameters (R, C, V_source)
3. Run the Simulink simulation
4. Extract and plot voltage/current data
5. Calculate and display physical metrics

## 📊 Circuit Parameters

Default configuration:

| Parameter | Value | Description |
|-----------|-------|-------------|
| R | 1000 Ω | Resistance |
| C | 1000 µF | Capacitance |
| V_source | 15 V | Supply voltage |
| τ (Tau) | 1 s | Time constant (R × C) |
| Period | 10 s | Total simulation period |
| Pulse Width | 5 s | Charging duration |

These parameters can be easily modified in the script.

## 📈 Results

The simulation generates two figures:

**Figure 1 - Voltage Analysis:**
- Blue solid line: Simulated capacitor voltage (charge + discharge)
- Green dashed line: Theoretical charging curve
- Shows exponential rise during charging and exponential decay during discharging

**Figure 2 - Current Analysis:**
- Red line: Circuit current evolution
- Shows peak at t=0, exponential decrease during charging
- Negative current during discharging phase

**Console Output:**
```
--- Simulation Results ---
Maximum Current Peak: 0.0150 A
Voltage before discharge: 14.99 V
Energy Stored in Capacitor: 0.1124 Joules
--------------------------
```

## 🔬 Physical Validation

The simulation respects fundamental physical laws:

- **Kirchhoff's Mesh Law**: V_source = V_R + V_C at all times
- **Voltage Continuity**: No instantaneous jumps in capacitor voltage
- **Current Discontinuity**: Instant jump at switch closure (expected behavior)
- **Time Constant**: At t = τ, voltage reaches 63% of final value
- **Energy Conservation**: E = ½CV² correctly calculated

## 💻 Code Structure

```matlab
%% 1. PARAMETER DEFINITION
% Define R, C, V_source, Tau, pulse generator settings

%% 2. RUNNING THE SIMULATION
% Execute Simulink model programmatically

%% 3. DATA RETRIEVAL
% Extract time and signal values from output structure

%% 4. FIGURE 1: VOLTAGE ANALYSIS
% Plot simulation vs theory for charging phase

%% 5. FIGURE 2: CURRENT ANALYSIS
% Plot current evolution

%% 6. POST-PROCESSING & METRICS
% Calculate max current, stored energy
```

## 👨‍💻 Author

**GIL Antony**

* GitHub: [@AntonyGil1999](https://github.com/AntonyGil1999)
* Project Link: [Capacitor Charging and Discharging Simulation](https://github.com/AntonyGil1999/Capacitor-charging-and-discharging-simulation)

## 📝 License

This project was created as part of the MATLAB Programming course at Politechnika Krakowska im. Tadeusza Kościuszki.

## 🙏 Acknowledgments

* Course instructor: Marcin Pawlik
* MATLAB Programming course
* Politechnika Krakowska im. Tadeusza Kościuszki
* MathWorks documentation
