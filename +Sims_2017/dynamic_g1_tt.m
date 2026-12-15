function [T_order, T] = dynamic_g1_tt(y, x, params, steady_state, T_order, T)
if T_order >= 1
    return
end
[T_order, T] = Sims_2017.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
T_order = 1;
if size(T, 1) < 25
    T = [T; NaN(25 - size(T, 1), 1)];
end
T(9) = (-(params(1)*y(28)))/(y(15)*y(15));
T(10) = params(1)/y(15);
T(11) = getPowerDeriv(y(17),1-params(2),1);
T(12) = (-y(23))/(y(7)*y(7));
T(13) = getPowerDeriv(y(7),params(2),1);
T(14) = y(21)*T(13);
T(15) = 2*(y(23)/y(7)-params(3));
T(16) = T(2)*T(12)*T(15);
T(17) = (-y(36))/(y(20)*y(20));
T(18) = 2*(y(36)/y(20)-params(3));
T(19) = y(20)*y(36)*params(4)*T(17)-y(36)*params(4)*(y(36)/y(20)-params(3));
T(20) = (-(params(2)*y(35)))/(y(20)*y(20))+y(38)*(T(19)/(y(20)*y(20))-T(2)*T(17)*T(18));
T(21) = 1/y(7);
T(22) = T(2)*T(15)*T(21);
T(23) = 1/y(20);
T(24) = params(4)*(y(36)/y(20)-params(3))+y(36)*params(4)*T(23);
T(25) = y(38)*(T(24)/y(20)-T(2)*T(18)*T(23));
end
