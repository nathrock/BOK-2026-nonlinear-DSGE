function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = SGU_2003.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 20
    T = [T; NaN(20 - size(T, 1), 1)];
end
T(12) = getPowerDeriv(y(14)-T(6)/params(2),(-params(1)),1);
T(13) = getPowerDeriv(T(11),1-params(1),1);
T(14) = getPowerDeriv(y(15),1-params(7),1);
T(15) = getPowerDeriv(y(15),params(2),1);
T(16) = T(12)*(-(T(15)/params(2)));
T(17) = getPowerDeriv(y(15),params(2)-1,1);
T(18) = (-1)/(y(16)*y(16));
T(19) = getPowerDeriv(y(5),params(7),1);
T(20) = y(19)*T(19);
end
