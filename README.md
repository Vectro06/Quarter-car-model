# Quarter-car-model
This MATLAB code models a quarter-car driving across a bump in the road and shows subsequent oscillations with various plots.

This code is part of a larger lab assignment and is therefore built around answering different questions about the oscillations 
and mainly how different numerical methods work and what their limits are. These become apparent when transitioning to a stiff ODE
for example. The last part is the actual parameter optimisation where "comfort" is increased by reducing the bumpiness of the ride
while also making sure that the safety is still the same as before.

Run the code by running quartercar in a MATLAB command window. Further instructions are given when running the program.

![Original values of feather constants](Amplitude_original.png)

![Optimized values of feather constants](Amplitude_optimized.png)
