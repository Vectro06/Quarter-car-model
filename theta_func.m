function [time_steps_out, results_out] = theta_func(f, g, time_span, initial_conditions, step_length, theta, constants)
%THETA_FUNC Summary of this function goes here
%   y_(n+1) = y_n + dt*((1-theta)*(A*y_n + g_n) + theta*(A*y_(n+1) +
%   g_(n+1))

    current_y = initial_conditions;

    start_time = time_span(1);
    end_time = time_span(2);
    steps = round((end_time-start_time)/step_length);
    time_steps = linspace(start_time, end_time, steps+1);

    results = zeros(length(initial_conditions), steps+1);
    results(:,1) = current_y;

    I = eye(size(constants.A));

    % Calculate initial G
    G_current = g(time_steps(1), constants);
    
    for k = 1:steps
        G_next = g(time_steps(k+1), constants);

        % HL efter att vi delat upp med y_(n+1) på VL
        rhs = (I + (1-theta)*step_length*constants.A)*current_y ...
            + step_length*((1-theta)*G_current + theta*G_next);

        % Calculate next y
        current_y = (I-theta*step_length*constants.A)\rhs;

        results(:,k+1) = current_y;

        G_current = G_next;


    end

    results_out = results;
    time_steps_out = time_steps;

    function next_y = theta_step(current_time, current_y, step_length, A, theta)
        next_y = (I - step_length*theta*A)\(current_y + step_length *((1 - theta) * y_dot + theta*G_next));
    end
end