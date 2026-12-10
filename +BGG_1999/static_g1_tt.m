function [T_order, T] = static_g1_tt(y, x, params, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BGG_1999.static_resid_tt(y, x, params, T_order, T);
T_order = 1;
if size(T, 1) < 14
    T = [T; NaN(14 - size(T, 1), 1)];
end
T(9) = ((y(7)*y(5)-y(15))*y(7)*y(6)*params(7)*y(13)-y(7)*y(5)*y(7)*y(6)*params(7)*y(13))/((y(7)*y(5)-y(15))*(y(7)*y(5)-y(15)));
T(10) = y(7)*y(6)-(y(7)*T(1)+(y(7)*y(5)-y(15))*T(9));
T(11) = ((y(7)*y(5)-y(15))*y(5)*y(6)*params(7)*y(13)-y(5)*y(5)*y(7)*y(6)*params(7)*y(13))/((y(7)*y(5)-y(15))*(y(7)*y(5)-y(15)));
T(12) = y(6)*y(5)-(y(5)*T(1)+(y(7)*y(5)-y(15))*T(11));
T(13) = 1/y(11)/params(8);
T(14) = (-((y(7)*y(5)-y(15))*y(5)*y(7)*y(6)*params(7)*y(13)/((y(7)*y(5)-y(15))*(y(7)*y(5)-y(15)))-T(1)));
end
