function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = BPRT_2024.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 29
    T = [T; NaN(29 - size(T, 1), 1)];
end
T(13) = getPowerDeriv(y(22),1-params(3),1);
T(14) = 1/y(28);
T(15) = getPowerDeriv(T(6),params(2),1);
T(16) = (-y(7))/(y(28)*y(28));
T(17) = getPowerDeriv(y(30),1-params(10),1);
T(18) = params(11)*getPowerDeriv(y(32),params(10),1);
T(19) = 1/y(20);
T(20) = getPowerDeriv(T(7),T(8),1);
T(21) = getPowerDeriv(T(7),1-T(8),1);
T(22) = 1/y(41);
T(23) = getPowerDeriv(T(9),T(8),1);
T(24) = (1-params(4)+params(6))*T(22)*T(23)/params(7)+T(22)/(params(5)-1);
T(25) = getPowerDeriv(y(20),params(3),1);
T(26) = y(37)*T(25);
T(27) = (-y(40))/(y(20)*y(20));
T(28) = (-y(61))/(y(41)*y(41));
T(29) = (1-params(4)+params(6))*T(23)*T(28)/params(7)+T(28)/(params(5)-1);
end
