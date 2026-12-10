function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = SGU_2003.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 12
    T = [T; NaN(12 - size(T, 1), 1)];
end
T(9) = getPowerDeriv(y(1)-T(4)/params(2),(-params(1)),1);
T(10) = getPowerDeriv(T(8),1-params(1),1);
T(11) = getPowerDeriv(y(2),params(2),1);
T(12) = T(9)*(-(T(11)/params(2)));
end
