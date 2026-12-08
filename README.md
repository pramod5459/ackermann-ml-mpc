# Learning-Based Model Predictive Control for an Ackermann Mobile Robot

**Pramod Panta | University of Alberta | MEC E 788 graduate course project, 2021**

Simulation study combining data-driven vehicle modeling with constrained model predictive control (MPC) for trajectory tracking and lane-changing maneuvers.

## Approach

1. Generate synthetic state trajectories using an Ackermann kinematic (bicycle) model with randomized steering inputs.
2. Train and compare support vector regression (SVR), a shallow artificial neural network (ANN), and an LSTM.
3. Evaluate regression performance using R², RMSE, MSE and MAE.
4. Identify a linear state-space model using ARX system identification and design a linear MPC controller.
5. Use the shallow ANN as a prediction model for nonlinear MPC and compare trajectory tracking and constraint handling.

The LSTM had the strongest prediction performance in the original study, but the 10-neuron ANN was selected for nonlinear MPC because it was simpler to integrate.

## Original simulation results

| Controller | Tracking | Constraints | Reported computation time |
|---|---|---|---:|
| Linear MPC | Good | Good | 0.251 s |
| Nonlinear MPC | Comparatively better | Better | 19.51 s |

These are historical results from the original course report, not new benchmarks or real-time hardware measurements. Nonlinear MPC traded higher computational cost for improved tracking and constraint handling. The original report notes imperfect controller tuning and remaining deviations from the reference trajectory.

## Repository structure

- `model_learning/`: Ackermann Simulink model, synthetic data, SVR models, ANN functions, and LSTM training scripts.
- `predictive_control/LMPC/`: ARX identification, linear MPC scripts, data and Simulink model.
- `predictive_control/NMPC/`: neural prediction function, data and nonlinear MPC Simulink model.

## Environment and reproduction

Original MATLAB/Simulink coursework from 2021. Relevant toolboxes include Statistics and Machine Learning, Deep Learning, System Identification, Control System and Model Predictive Control.

Open the Simulink models and associated scripts in MATLAB. Use the included synthetic data for model learning and system identification. Some archived scripts depend on variables in the MATLAB base workspace and may require manual initialization or adaptation to newer releases. The original code is preserved for portfolio review, not presented as a fully automated reproducible benchmark.

This is a simulation-only educational project, not a validated vehicle controller. It has not been rerun in the current environment.

## Future directions

- Compare learned and analytical dynamics under unseen trajectories.
- Improve controller tuning and trajectory-level validation.
- Evaluate accuracy versus online computation cost.
- Investigate transfer to real mobile robots.

See [coursework](coursework/README.md) for additional student coding assignments. Lecture notes, third-party papers, instructor-provided solutions and student identifiers are excluded.
