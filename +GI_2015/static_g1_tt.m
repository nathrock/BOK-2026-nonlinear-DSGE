function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = GI_2015.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 10
    T = [T; NaN(10 - size(T, 1), 1)];
end
T(8) = getPowerDeriv(y(2),(-1),1);
T(9) = getPowerDeriv(y(9),params(6),1);
T(10) = getPowerDeriv(y(9),params(6)-1,1);
end
