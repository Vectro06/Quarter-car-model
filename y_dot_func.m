function [y_dot] = y_dot_func(time, y, constants)
% Define matrices used in function
% Borde kanske definieras endast en gång?
constants.G = G_func(time, constants);

y_dot = constants.A*y + constants.G;
end
