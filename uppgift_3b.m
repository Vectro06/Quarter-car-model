function uppgift_3b(time_step_to_test, constants)
    [~, time_step_max, ~] = max_time_step_for_absolute_convergence(constants);

    if time_step_to_test < time_step_max
        fprintf("Tidssteget %g är inom stabilitetsområdet. Det största tillåtna tidssteget är %g.", time_step_to_test, time_step_max)
    else
        fprintf("Tidssteget %g är utanför stabilitetsområdet. Det största tillåtna tidssteget är %g.", time_step_to_test, time_step_max)
    end
end