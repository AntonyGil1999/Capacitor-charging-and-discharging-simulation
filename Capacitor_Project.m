clc; close all; clear all; % Nettoyage complet de l'espace de travail

%% 1. PARAMETER DEFINITION
% Variables sent to Simulink Workspace
R = 1000;          % Resistance in Ohms
C = 1000e-6;       % Capacitance in Farads
V_source = 15;     % Supply Voltage in Volts
Tau = R * C;       % Theoretical Time Constant (s)

% Pulse Generator Control Parameters
% These define when the switch toggles based on samples
Period_generator = 14; 
Pulse_width_generator = 7; 

%% 2. RUNNING THE SIMULATION
% We programmatically run the Simulink model named 'Condensateur.slx'
% The 'out' variable will contain all simulation results
out = sim('Simulink_Capacitor.slx'); 

%% 3. DATA RETRIEVAL (From Structure to Vectors)
% Extracting time and signal arrays from the 'out' structure
t1 = out.Vc.time;
t2 = out.I.time;
Vc_values = out.Vc.signals.values;
I_values  = out.I.signals.values;

%% 4. FIGURE 1: VOLTAGE ANALYSIS
figure(1); 
% Plot Simulation Data (Blue)
plot(t1, Vc_values, 'LineWidth', 1.5, 'Color', 'b');
grid on;
hold on;

% --- Theoretical Validation (Programming Logic) ---
% Logical indexing: Select time points before the switch toggles
t_theory = t1(t1 <= Pulse_width_generator); 

% Mathematical Model: Vc = E * (1 - exp(-t/RC))
Vc_theory = V_source * (1 - exp(-t_theory / Tau)); 

% Plot Theory (Green Dashed)
plot(t_theory, Vc_theory, '--g', 'LineWidth', 2); 

xlabel('Time (s)');
ylabel('Voltage (V)');
title('Capacitor Voltage: Simulation vs Theory');
legend('Simulation (Charge & Discharge)', 'Theory (Ideal Charge)');
hold off;

%% 5. FIGURE 2: CURRENT ANALYSIS
figure(2);
plot(t2, I_values, 'LineWidth', 1.5, 'Color', 'r');
xlabel('Time (s)');
ylabel('Current (A)');
title('Circuit Current Evolution');
grid on;

%% 6. POST-PROCESSING & METRICS (Advanced Analysis)
% Inspired by "Simulink Exercise Set Advanced" - Data Logging Section
% Using MATLAB programming to calculate physical properties from data arrays

% 1. Calculate Maximum Current (Programming: finding max in array)
[max_I, index_I] = max(I_values);
fprintf('--- Simulation Results ---\n');
fprintf('Maximum Current Peak: %.4f A\n', max_I);

% 2. Calculate Energy Stored at full charge
% Formula: E = 0.5 * C * V^2
% We take the voltage just before the discharge starts (at t=5s approx)
voltage_at_switch = Vc_values(find(t1 >= Pulse_width_generator, 1)); % Find first value after 5s
Energy_stored = 0.5 * C * voltage_at_switch^2;

fprintf('Voltage before discharge: %.2f V\n', voltage_at_switch);
fprintf('Energy Stored in Capacitor: %.4f Joules\n', Energy_stored);
fprintf('--------------------------\n');