function [k1_out, k2_out] = newton_func(starting_guess, tol, max_iterations, tau_k, tau_s)
%NEWTON_FUNC2 
% Testa köra med till exempel [k1, k2] = newton_func2([5400, 135000], 1e-9, 10000, 0.71, 1)
% I terminalen. Detta ger korrekt värde på åtminstone k1

current_iteration = 1;
current_guess = transpose(starting_guess);

transf_functions = transfer_functions(current_guess(1), current_guess(2), tau_k, tau_s);

while (max(abs(transf_functions)) >= tol && current_iteration <= max_iterations)
    current_iteration = current_iteration + 1;

    current_jacobian = Jacobian_transfer_functions(current_guess(1), current_guess(2));
    current_step = -current_jacobian\transf_functions;
    current_guess = current_guess + current_step;

    transf_functions = transfer_functions(current_guess(1), current_guess(2), tau_k, tau_s);
end
    
k1_out = current_guess(1);
k2_out = current_guess(2);

%Kolla tolerans
%F = transfer_functions(k1_out, k2_out, 0.71, 1);
%disp(F)

end