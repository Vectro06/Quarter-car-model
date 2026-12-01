function uppgift_5a(starting_guess, tol, max_iterations, tau_k, tau_s)
%UPPGIFT_5A Summary of this function goes here
%   Detailed explanation goes here
    [k1_optimized, k2_optimized] = newton_func(starting_guess, tol, max_iterations, tau_k, tau_s);
    fprintf("De nya k-värdena blir k1 = %g och k2 = %g", k1_optimized, k2_optimized)
end