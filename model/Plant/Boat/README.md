# Boat Plant Model

This model is contributed by shaolong Yang, xingyun Gao, yanhao Sun, yanji Zhu, and xianbo Xiang from the School of Naval Architecture and Ocean Engineering of Huazhong University of Science and Technology with support of FMT teams. The model can be referenced from Rapid Development Method of Autopilot Controller for Unmanned Surface Vehicles Based on ROS Hardware in Loop Simulation(DOI:10.27157/d.cnki.ghzku.2021.005521) as well as Design and Verification of Unmanned Surface Vehicle's Autopilot Based on Integral Line of Sight Guidance(2024 14th Asian Control Conference (ASCC), Dalian, China, 2024, pp. 374-380). 
  
The current Boat Plant uses two forward-only axial thrusters in place of the original single thruster and rudder. The hull dynamics and virtual sensor models are unchanged.

The image below shows the original reference vessel.

<p align="center">
  <img src="https://github.com/user-attachments/assets/40a8f888-ea01-47e7-b581-0e860de6e94b" width="50%">
</p>

## Environment
- MATLAB 2018b or higher

## Actuator

The third root input, `Thruster_Cmd`, is a `single` vector with two already-mixed, normalized commands: `[left, right]`. Each command is limited to `[0, 1]`; zero is stopped, one is full forward. PWM decoding and mixing are outside this model. `Environment_Info` and `States_Init` retain their existing interfaces.

The actuator provides body-frame force `[FL + FR; 0; 0]` and moment `[0; 0; -yL*FL - yR*FR]`, where `FL` and `FR` are the left and right thrust and lateral offsets are positive to the right (FRD). With symmetric thrust and mounting, equal commands cancel yaw; greater left thrust gives positive yaw moment. The defaults in `plant_model_init.m` (9.6 N per thruster, offsets of −0.25/+0.25 m) are simulation assumptions, not measured vehicle parameters.

This is the standalone water-mode Plant. The shared MILSIM input previously carries a `Control_Out` bus and needs an adapter for this model; its old throttle/rudder signals must not be reinterpreted as left/right commands. A common-state rotary-wing/boat Plant is a separate integration step.
