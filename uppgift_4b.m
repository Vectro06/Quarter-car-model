function uppgift_4b(interval, ic, alphas, thetas, constants, time_step_0)
%UPPGIFT_4B Summary of this function goes here
%   Detailed explanation goes here
    
    %Försöka implementera så att den visar all data tillsammans med alpha
    %och theta?
    for theta = thetas
        for alpha = alphas
            step_length = alpha * time_step_0;
            [theta_time_steps, theta_approximations] = theta_func(@y_dot_func, @G_func, interval, ic, step_length, theta, constants);
            ode45_options = odeset('RelTol',1e-11, 'AbsTol', 1e-11, 'InitialStep',1e-9); 
            [~, ode45_approximations] = ode45(@(t, y) y_dot_func(t, y, constants), theta_time_steps, ic, ode45_options);
            
            error_for_timesteps = abs(transpose(theta_approximations(2, :)) - ode45_approximations(:, 2));
            
            [max_error, ~] = max(error_for_timesteps);
            fprintf("\nAlpha: %g, Theta: %g.   -   Max error: %g", alpha, theta, max_error)

            % Theta = 0,5 (implicita trapetsmetoden) konvergerar med
            % noggrannhetsordning 2. Detta kan vi se då felet minskar med en
            % faktor 1/4 för varje halvering av steglängden.

            % Theta = 1 (bakåt Euler) är linjär. Den konvergerar med
            % noggrannhetsordning 1, dvs en halvering av steglängden ger en
            % halvering av felet.

            % Detta stämmer med vad vi förväntar oss.
        end
    end  
end