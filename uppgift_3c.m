function uppgift_3c(interval, ic, alphas_to_test, constants)
    [~, time_step_max, ~] = max_time_step_for_absolute_convergence(constants);

    for alpha = alphas_to_test
        [euler_time_steps, euler_approximations] = alpha_test(interval, ic, alpha, time_step_max, constants);
        figure('Name', sprintf("3c - alpha = %g", alpha))
        plot(transpose(euler_time_steps), transpose(euler_approximations(2, :)))
    end
end
