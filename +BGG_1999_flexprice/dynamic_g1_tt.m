function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BGG_1999_flexprice.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 12
    T = [T; NaN(12 - size(T, 1), 1)];
end
T(9) = 1/y(47)/y(23);
T(10) = exp((-(T(7)*T(7)))/2)/2.506628274631;
T(11) = exp((-((T(7)-y(23))*(T(7)-y(23))))/2)/2.506628274631;
T(12) = (y(23)*y(23)-T(6))/(y(23)*y(23));
end
