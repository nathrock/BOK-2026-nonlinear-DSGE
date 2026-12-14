function [T_order, T] = dynamic_g2_tt(y, x, params, steady_state, T_order, T)
if T_order >= 2
    return
end
[T_order, T] = BGG_1999_flexprice.sparse.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
T_order = 2;
if size(T, 1) < 35
    T = [T; NaN(35 - size(T, 1), 1)];
end
T(30) = (-((-y(45))*(y(7)+y(7))))/(y(7)*y(7)*y(7)*y(7));
T(31) = (-1)/(y(47)*y(47))/y(23);
T(32) = (-(1/y(47)))/(y(23)*y(23));
T(33) = T(23)*(-(T(7)*T(27)+T(7)*T(27)))/2/2.506628274631;
T(34) = (y(23)*y(23)*y(23)-(y(23)*y(23)-T(6))*(y(23)+y(23)))/(y(23)*y(23)*y(23)*y(23));
T(35) = T(25)*(-((T(7)-y(23))*(T(27)-1)+(T(7)-y(23))*(T(27)-1)))/2/2.506628274631;
end
