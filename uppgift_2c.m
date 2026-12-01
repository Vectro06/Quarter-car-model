function uppgift_2c(interval, ic, first_time_step, second_time_step, constants)
%UPPGIFT_2C Summary of this function goes here
%   Detailed explanation goes here
    ode45_options = odeset('RelTol',1e-6, 'InitialStep',1e-4, 'Refine',1); %% Refine satt till 1 så att den endast returnerar stegen den tog.
    [ode45_time_steps, ode45_approximations] = ode45(@(t, y) y_dot_func(t, y, constants), interval, ic, ode45_options);
    [euler_time_steps_1, euler_approximations_1] = euler_func(@y_dot_func, interval, ic, first_time_step, constants);
    [euler_time_steps_2, euler_approximations_2] = euler_func(@y_dot_func, interval, ic, second_time_step, constants);
    figure('Name', "2c")
    plot(transpose(euler_time_steps_1), transpose(euler_approximations_1(2, :)))
    hold on
    plot(transpose(euler_time_steps_2), transpose(euler_approximations_2(2, :)))
    hold on
    plot(transpose(ode45_time_steps), transpose(ode45_approximations(:, 2)))
    legend(sprintf('Euler - %g', first_time_step), sprintf('Euler - %g', second_time_step), 'ODE45')
end