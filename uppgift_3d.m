function uppgift_3d(interval, ic, alphas, constants)
    [eigenvalues, time_step_max, first_index] = max_time_step_for_absolute_convergence(constants);
    fprintf("Det maximala tidssteget är %g, vilket hör ihop med egenvärde nummer %g.", time_step_max, first_index)
    fprintf("\nEgenvärdena är:\n")
    disp(eigenvalues)

    for alpha = alphas
        [euler_time_steps, euler_approximations] = alpha_test(interval, ic, alpha, time_step_max, constants);
        figure('Name', sprintf("3d - alpha = %g", alpha))
        plot(transpose(euler_time_steps), transpose(euler_approximations(2, :)))
    end
end