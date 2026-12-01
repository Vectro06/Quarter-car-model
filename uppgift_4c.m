function uppgift_4c(rel_tol_1, rel_tol_2, interval, ic, constants)
%UPPGIFT_4C Summary of this function goes here
%   Detailed explanation goes here
    ode_1_options = odeset('RelTol', rel_tol_1, 'InitialStep',1e-4, 'Refine',1); %% Refine satt till 1 så att den endast returnerar stegen den tog.
    ode_2_options = odeset('RelTol', rel_tol_2, 'InitialStep',1e-4, 'Refine',1); %% Refine satt till 1 så att den endast returnerar stegen den tog.
    
    tic
        [ode45_time_steps_1, ~] = ode45(@(t, y) y_dot_func(t, y, constants), interval, ic, ode_1_options);
    ode_45_1_time = toc;
    tic
        [ode45_time_steps_2, ~] = ode45(@(t, y) y_dot_func(t, y, constants), interval, ic, ode_2_options);
    ode_45_2_time = toc;
    tic
        [ode23s_time_steps_1, ~] = ode23s(@(t, y) y_dot_func(t, y, constants), interval, ic, ode_1_options);
    ode_23s_1_time = toc;
    tic
        [ode23s_time_steps_2, ~] = ode23s(@(t, y) y_dot_func(t, y, constants), interval, ic, ode_2_options);
    ode_23s_2_time = toc;

    figure('Name', sprintf("4c - ODE45 plots (c_2 = %g)", constants.c_2))
    ode45_time_steps_1_less_last = ode45_time_steps_1;
    ode45_time_steps_1_less_last(end) = [];
    plot(ode45_time_steps_1_less_last, diff(ode45_time_steps_1))

    hold on
    ode45_time_steps_2_less_last = ode45_time_steps_2;
    ode45_time_steps_2_less_last(end) = [];
    plot(ode45_time_steps_2_less_last, diff(ode45_time_steps_2))

    legend(sprintf('ODE45 - Rel tol: %g', rel_tol_1), sprintf('ODE45 - Rel tol: %g', rel_tol_2))
    fprintf("Antal tidsteg ODE45\n")
    fprintf("RelTol %g: Total tid(%g), Antal tidssteg (%g), Tid per tidssteg (%g) \n", rel_tol_1, ode_45_1_time, length(ode45_time_steps_1_less_last), ode_45_1_time/length(ode45_time_steps_1_less_last))
    fprintf("RelTol %g: Total tid(%g), Antal tidssteg (%g), Tid per tidssteg (%g) \n", rel_tol_2, ode_45_2_time, length(ode45_time_steps_2_less_last), ode_45_2_time/length(ode45_time_steps_2_less_last))

    figure('Name', sprintf("4c - ODE23s plots (c_2 = %g)", constants.c_2))
    ode23s_time_steps_1_less_last = ode23s_time_steps_1;
    ode23s_time_steps_1_less_last(end) = [];
    plot(ode23s_time_steps_1_less_last, diff(ode23s_time_steps_1))

    hold on
    ode23s_time_steps_2_less_last = ode23s_time_steps_2;
    ode23s_time_steps_2_less_last(end) = [];
    plot(ode23s_time_steps_2_less_last, diff(ode23s_time_steps_2))
    legend(sprintf('ODE23s - Rel tol: %g', rel_tol_1), sprintf('ODE23s - Rel tol: %g', rel_tol_2))

    fprintf("ODE23s\n")
    fprintf("RelTol %g: Total tid(%g), Antal tidssteg (%g), Tid per tidssteg (%g) \n", rel_tol_1, ode_23s_1_time, length(ode23s_time_steps_1_less_last), ode_23s_1_time/length(ode23s_time_steps_1_less_last))
    fprintf("RelTol %g: Total tid(%g), Antal tidssteg (%g), Tid per tidssteg (%g) \n", rel_tol_2, ode_23s_2_time, length(ode23s_time_steps_2_less_last), ode_23s_2_time/length(ode23s_time_steps_2_less_last))

    % För ODE45 kräver det styva problemet betydligt fler tidssteg än det
    % icke-styva problem. Därmed är ODE23s betydligt effektivare.

    % För icke-styva problem är däreot ODE45 effektivare än ODE23s då
    % ODE23s fortfarande kräver relativt många tidssteg medan antalet
    % tidssteg ODE45 tar minskar dramatiskt.

    % En minskning av toleransen kräver betydligt fler tidssteg av ODE23s än vad det gör för ODE45. För 
    % styva problem där toleransen är väldigt väldigt liten kan alltså
    % ODE45 ändå vara effektivare.
end