function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BPRT_2024.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 13
    T = [T; NaN(13 - size(T, 1), 1)];
end
T(11) = getPowerDeriv(T(6),1/params(5),1);
T(12) = 1/y(20)*T(11);
T(13) = getPowerDeriv(T(6),1-1/params(5),1);
end
