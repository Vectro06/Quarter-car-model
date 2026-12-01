function uppgift_2a(interval, ic, constants)
    ode45_options = odeset('RelTol',1e-6, 'InitialStep',1e-4, 'Refine', 4); %% Refine satt till 1 så att den endast returnerar stegen den tog.
    [ode45_time_steps, ode45_approximations] = ode45(@(t, y) y_dot_func(t, y, constants), interval, ic, ode45_options);
    figure('Name', "2a")
    plot(transpose(ode45_time_steps), transpose(ode45_approximations(:, 1)))
    hold on
    plot(transpose(ode45_time_steps), transpose(ode45_approximations(:, 2)))
    legend('Ode45 - z_1', 'Ode45 - z_2')
end