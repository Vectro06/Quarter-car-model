function [eigenvalues, time_step_max, first_index] = max_time_step_for_absolute_convergence(constants)
    eigenvalues = eig(constants.A);
    time_step_eigen = -2.*(real(eigenvalues)) ./ (abs(eigenvalues).^2);
    [time_step_max, first_index] = min(time_step_eigen);
end