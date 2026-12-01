function [height] = h_func(H, v, L, t)
%Höjden h(t) enligt labblydelsen
    if t > 0 && t <= L/v
        height = H/2*(1-cos(2*pi*v*t/L));
    else
        height = 0;
    end
end
