function uppgift_4a(interval, ic, alphas, theta, constants)
    [~, time_step_max, ~] = max_time_step_for_absolute_convergence(constants);
    for alpha = alphas
        [theta_time_steps, theta_approximations] = theta_func(@y_dot_func, @G_func, interval, ic, time_step_max*alpha, theta, constants);
        figure('Name', sprintf("4a (theta = %g, alpha = %g", theta, alpha))
        plot(transpose(theta_time_steps), transpose(theta_approximations(2, :)))
    end
end