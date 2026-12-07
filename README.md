# Quadcopter Altitude Control

A MATLAB/Simulink experiment in single-axis quadcopter altitude tracking. A
continuous PID controller tracks a 5 m step over a 10 s simulation. The plant
models total thrust saturation, a first-order motor response, gravity, and two
integrators from acceleration to altitude. The Scope compares reference
altitude with simulated altitude.

## Run the saved model

Use MATLAB and Simulink R2025b. Set the Current Folder to this repository, then
run the following in the MATLAB Command Window.

```matlab
altitudeParameters
open_system("Drone_Altitude_1DOF")
sim("Drone_Altitude_1DOF");
```

[altitudeParameters.m](altitudeParameters.m) defines the mass, gravity, thrust
bounds, motor lag and PID gains expected by the saved model. Run
[buildAltitudeModel.m](buildAltitudeModel.m) to assemble the controller and
plant from code. The generator creates an in-memory model and closes any
previously loaded model of the same name.

The earlier PID sketch is preserved under [history](history). This package
contains a simulation of the vertical axis. Flight hardware, attitude dynamics,
and onboard deployment are outside the model's scope.
