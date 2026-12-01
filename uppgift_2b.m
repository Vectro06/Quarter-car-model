function uppgift_2b(interval, ic, constants)
    ode45_options = odeset('RelTol',1e-9, 'AbsTol', 1e-8, 'InitialStep',1e-4, 'Refine',1); %% Refine satt till 1 så att den endast returnerar stegen den tog.
    [ode45_time_steps, ode45_approximations] = ode45(@(t, y) y_dot_func(t, y, constants), interval, ic, ode45_options);
    
    figure('Name', "2b")
    time_steps_less_last = ode45_time_steps;
    time_steps_less_last(end) = [];
    plot(time_steps_less_last, diff(ode45_time_steps))
    legend('Storlek på steg / Tid (Ode45)')
    hold on
    plot(transpose(ode45_time_steps), transpose(ode45_approximations(:, 1)))
    legend('Ode45 - z_1')
end