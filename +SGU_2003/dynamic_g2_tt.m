function [T_order, T] = dynamic_g2_tt(y, x, params, steady_state, T_order, T)
if T_order >= 2
    return
end
[T_order, T] = SGU_2003.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
T_order = 2;
if size(T, 1) < 24
    T = [T; NaN(24 - size(T, 1), 1)];
end
T(21) = getPowerDeriv(y(14)-T(6)/params(2),(-params(1)),2);
T(22) = getPowerDeriv(y(15),params(2),2);
T(23) = (-(T(15)/params(2)))*(-(T(15)/params(2)))*T(21)+T(12)*(-(T(22)/params(2)));
T(24) = getPowerDeriv(T(11),1-params(1),2);
end
