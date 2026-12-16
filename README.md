# Open-Loop V/f Control of a Three-Phase Induction Motor

MATLAB/Simulink (R2025b, Specialized Power Systems) simulation of a three-phase induction motor drive using open-loop V/f scalar control.

## Overview
A DC source feeds a Universal Bridge inverter driving an Asynchronous Machine (SI units). MATLAB Function blocks generate the frequency and voltage command and the three-phase PWM references. A load-torque step is applied during the run.

## Model summary
- Motor: 7.5 kW, 400 V LL, 50 Hz, 2 pole pairs
- Inertia 0.03 kg.m2, friction 0.001 N.m.s/rad
- Control: V/f ramp, constant V/f ratio (400 V / 50 Hz)
- PWM carrier: 5 kHz
- Solver: discrete powergui, sample time 2e-6 s

## Files
- src/OpenLoop_Vf_InductionMotor.slx: main model
- src/Frequency_Voltage_Command.m: frequency and voltage command
- src/ThreePhase_References.m: three-phase reference generation
- reports/: report and presentation

## How to run
1. Open MATLAB R2025b with Simulink and Simscape Electrical.
2. Open src/OpenLoop_Vf_InductionMotor.slx.
3. Run the simulation and view the scopes.

## Results
![Speed response](results/speed-response-load-step.png)
Describe: speed ramp, load step time, speed drop, final steady speed.

## Limitations
- Open loop: no speed or current feedback, so speed falls under load.
- Simulation only, with no hardware validation.

## Licence
All rights reserved. No use, copying or distribution without written permission from the author.
