function [T_order, T] = dynamic_g2_tt(y, x, params, steady_state, T_order, T)
if T_order >= 2
    return
end
[T_order, T] = Mendoza_2010.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
T_order = 2;
if size(T, 1) < 28
    T = [T; NaN(28 - size(T, 1), 1)];
end
T(27) = getPowerDeriv(T(4),(-params(4)),2);
T(28) = (-((-1)/(y(40)*y(40))));
end
