function [euler_time_steps, euler_approximations] = alpha_test(interval, ic, alpha, time_step_max, constants)
    modified_time_step = alpha*time_step_max;
    steps_alpha = round(((interval(2)-interval(1))/modified_time_step));
    [euler_time_steps, euler_approximations] = euler_func(@y_dot_func, interval, ic, steps_alpha, constants);
end