function [T_order, T] = dynamic_g3_tt(y, x, params, steady_state, T_order, T)
if T_order >= 3
    return
end
[T_order, T] = BPRT_2024.dynamic_g2_tt(y, x, params, steady_state, T_order, T);
T_order = 3;
if size(T, 1) < 52
    T = [T; NaN(52 - size(T, 1), 1)];
end
T(47) = getPowerDeriv(T(6),params(2),3);
T(48) = getPowerDeriv(T(7),T(8),3);
T(49) = getPowerDeriv(T(9),T(8),3);
T(50) = (y(20)*y(20)*y(20)*y(20)*(-(2*(-y(40))))-(-((-y(40))*(y(20)+y(20))))*(y(20)*y(20)*(y(20)+y(20))+y(20)*y(20)*(y(20)+y(20))))/(y(20)*y(20)*y(20)*y(20)*y(20)*y(20)*y(20)*y(20));
T(51) = (y(41)*y(41)*y(41)*y(41)*(-(2*(-y(61))))-(-((-y(61))*(y(41)+y(41))))*(y(41)*y(41)*(y(41)+y(41))+y(41)*y(41)*(y(41)+y(41))))/(y(41)*y(41)*y(41)*y(41)*y(41)*y(41)*y(41)*y(41));
T(52) = getPowerDeriv(T(7),1-T(8),3);
end
