function [k1_optimized, k2_optimized] = uppgift_5c(starting_guess, tol, max_iterations, tau_k, tau_s, constants)
%UPPGIFT_5C Summary of this function goes here
%   Detailed explanation goes here
    [k1_optimized, k2_optimized] = newton_func(starting_guess, tol, max_iterations, tau_k, tau_s);
    fprintf("De nya k-värdena blir k1 = %g och k2 = %g", k1_optimized, k2_optimized)
    
    uppgift_2a([0, 20], [0;0;0;0], constants)
    uppgift_2b([0, 20], [0;0;0;0], constants)
    uppgift_2c([0, 20], [0;0;0;0], 4000, 40000, constants)

    constants.k_1 = k1_optimized;
    constants.k_2 = k2_optimized;
    constants = build_constant_matrices(constants);

    uppgift_2a([0, 20], [0;0;0;0], constants)
    uppgift_2b([0, 20], [0;0;0;0], constants)
    uppgift_2c([0, 20], [0;0;0;0], 4000, 40000, constants)
end