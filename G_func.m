function [G_vector] = G_func(time, constants)
h = h_func(constants.H, constants.v, constants.L, time);
h_dot = h_dot_func(constants.H, constants.v, constants.L, time);
F = [0;
    (constants.k_2*h + constants.c_2*h_dot)];
G_vector = [zeros(2, 1);
    constants.M\F];
end
