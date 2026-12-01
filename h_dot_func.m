function [height_dot] = h_dot_func(H, v, L, t)
% Ändring av höjden h(t) per tidsenhet
    if t > 0 && t <= L/v
        height_dot = H/2*sin(2*pi*v*t/L)*(2*pi*v/L);
    else
        height_dot = 0;
    end
end
