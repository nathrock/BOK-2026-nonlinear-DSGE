function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = Sims_2017.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 7
    T = [T; NaN(7 - size(T, 1), 1)];
end
T(6) = params(4)/2*(-y(10))/(y(7)*y(7))*2*(y(10)/y(7)-params(3));
T(7) = params(4)/2*2*(y(10)/y(7)-params(3))*1/y(7);
end
