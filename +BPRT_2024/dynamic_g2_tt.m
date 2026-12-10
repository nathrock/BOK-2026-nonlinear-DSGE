function [T_order, T] = dynamic_g2_tt(y, x, params, steady_state, T_order, T)
if T_order >= 2
    return
end
[T_order, T] = BPRT_2024.dynamic_g1_tt(y, x, params, steady_state, T_order, T);
T_order = 2;
if size(T, 1) < 46
    T = [T; NaN(46 - size(T, 1), 1)];
end
T(30) = getPowerDeriv(y(30),1-params(10),2);
T(31) = params(11)*getPowerDeriv(y(32),params(10),2);
T(32) = getPowerDeriv(y(22),1-params(3),2);
T(33) = getPowerDeriv(y(20),params(3),2);
T(34) = y(37)*T(33);
T(35) = getPowerDeriv(T(6),params(2),2);
T(36) = (-1)/(y(28)*y(28));
T(37) = (-((-y(7))*(y(28)+y(28))))/(y(28)*y(28)*y(28)*y(28));
T(38) = getPowerDeriv(T(7),T(8),2);
T(39) = (-1)/(y(20)*y(20));
T(40) = getPowerDeriv(T(9),T(8),2);
T(41) = (-1)/(y(41)*y(41));
T(42) = (1-params(4)+params(6))*(T(23)*T(41)+T(22)*T(28)*T(40))/params(7)+T(41)/(params(5)-1);
T(43) = (-((-y(40))*(y(20)+y(20))))/(y(20)*y(20)*y(20)*y(20));
T(44) = (-((-y(61))*(y(41)+y(41))))/(y(41)*y(41)*y(41)*y(41));
T(45) = (1-params(4)+params(6))*(T(28)*T(28)*T(40)+T(23)*T(44))/params(7)+T(44)/(params(5)-1);
T(46) = getPowerDeriv(T(7),1-T(8),2);
end
