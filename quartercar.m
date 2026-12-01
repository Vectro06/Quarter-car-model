clear; clc

state = State.Setup;

%% Definiera globala variabler, delade av flera funktioner
constants.m_1 = 475;
constants.m_2 = 53;
constants.k_1 = 5400;
constants.k_2 = 135000;
constants.c_1 = 310;
constants.v = 65/3.6;
constants.H = 0.24;
constants.L = 1;

while state ~= State.End
    state.askToClearFigures()
    state = state.askForNewState();

    switch state
        case State.NoState
            fprintf("\nYou entered an invalid argument. Please see the available options.\n")
        case State.End
            return
        case State.Problem2a
            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_2a([0, 20], [0;0;0;0], constants)
        case State.Problem2b
            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_2b([0, 20], [0;0;0;0], constants)
        case State.Problem2c
            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_2c([0, 20], [0;0;0;0], 4000, 40000, constants)
        case State.Problem3a
            text = {"Stabilitetsvillkoret fås med en lösning med viss störning subtraherat med"
            "exakta lösningen. Vi använder dt = h."
            "z_(n+1) = z_n + h*(A*z_n + g(t))  (z_0 = y_0 + delta)"
            "u_(n+1) = u_n + h*(A*u_n + g(t))  (u_0 = y_0)"
            "z_(n+1) - y_(n+1) = "
            "e_(n+1) = e_n + h*A*e_n   (e_0 = delta)"
            ""
            "A diagonaliserbar ger A = S*D*inv(S) och med variabelbyte q_n := inv(S)*e_n fås" 
            "q_(n+1) = q_n + h*D*q_n"
            ""
            "Vi har nu kopplat isär ekvationerna och måste lösa för varje komponent i"
            "q_n, vilket ger att abs(1 + h*lamdba_k) < 1 för alla lamdba, dvs alla k."
            ""
            "Genom att utveckla abs(1 + h*lamdba_k)^2 (där lambda antas vara komplex) så"
            "får vi (lambda_k = L_k)"
            "abs(1 + h*lamdba_k)^2 = (1 + h*L_k)*(1 + h*konjugatet(L_k))="
            "= 1 + 2*h*(Re(L_k)) + h^2 * abs(L_k)^2 <= 1"
            "==> 2*(Re(L_k)) + h * abs(L_k)^2 <= 0"
            "==> h <= -2*(Re(L_k)) / abs(L_k)^2"

            "Detta betyder att dt_max måste väljas som det minsta av det värde HL får"
            "för alla lambda för att vi ska befinna oss innanför stabilitetsområdet."};
            str = sprintf('%s\n',text{:});
            fprintf(str)
        case State.Problem3b
            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_3b(5e-3, constants)
        case State.Problem3c
            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_3c([0, 5], [0;0;0;0], [0.9, 1, 1.1, 1.5], constants)
        case State.Problem3d
            constants.c_2 = 3e5;
            constants = build_constant_matrices(constants);
            uppgift_3d([0, 20], [0;0;0;0], [0.9, 1.1], constants)
        case State.Problem4a
            constants.c_2 = 3e5;
            constants = build_constant_matrices(constants);
            uppgift_4a([0, 3], [0;0;0;0], [1, 10, 30], 0.5, constants)
            uppgift_4a([0, 3], [0;0;0;0], [1, 10, 30], 1, constants)
        case State.Problem4b
            constants.c_2 = 3e5;
            constants = build_constant_matrices(constants);
            uppgift_4b([0, 0.05], [0;0;0;0], [1, 1/2, 1/4, 1/8, 1/16], [1/2, 1], constants, 5e-4)
        case State.Problem4c
            constants.c_2 = 3e5;
            constants = build_constant_matrices(constants);
            uppgift_4c(1e-3, 1e-6, [0, 3], [0;0;0;0], constants)

            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_4c(1e-3, 1e-6, [0, 3], [0;0;0;0], constants)
        case State.Problem5a
            uppgift_5a([5400, 135000], 1e-9, 1000, 0.71, 1)
        case State.Problem5b
            uppgift_5b([5400, 135000; 5000, 120000; 10000, 300000; 3000, 70000; 1200, 80000], 1e-9, 1000, 0.71, 1)
        case State.Problem5c
            constants.c_2 = 1200;
            constants = build_constant_matrices(constants);
            uppgift_5c([5400, 135000], 1e-9, 1000, 0.71, 1, constants)
    end
end



% Kommentar: De mindre exakta funktionerna (Euler vs ODE och Större
% tidssteg vs mindre dödar funktionen för tidigt.




%%  Uppgift 3 stabilitet
%%% b)
%%Uppgift 4
%Skapa theta_func som uppgiften vill ha och kalla den för theta 1/2 och 1.
theta = 0.5;

[theta_time_steps, theta_approximations] = theta_func(@y_dot_func, @G_func, [0, 3], [0;0;0;0], time_step_max*alpha, theta, constants);
figure('Name', "4")
plot(transpose(theta_time_steps), transpose(theta_approximations(2, :)))