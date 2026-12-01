function [time_steps_out, results_out] = euler_func(f, time_span, initial_conditions, steps, constants)
current_y = initial_conditions;
results = current_y;
start_time = time_span(1);
end_time = time_span(2);
step_length = (end_time-start_time)/steps;
time_steps = start_time + step_length*(1:steps);

    for current_time = time_steps
        y_dot = f(current_time, current_y, constants);
        current_y = current_y + step_length * y_dot;
        results = [results current_y];
    end

results_out = results;
time_steps_out = [start_time time_steps];
end