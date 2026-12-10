function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(8, 1);
end
[T_order, T] = GI_2015.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(16, 1);
    residual(1) = (y(18)^(-1)) - (y(17)*T(1)*y(23)/y(41));
    residual(2) = (y(22)) - (y(21));
    residual(3) = (y(21)) - (y(18)*T(2));
    residual(4) = (params(6)*y(27)) - ((params(6)-1)*y(28));
    residual(5) = (y(27)) - (y(22)*y(19)/y(18)+y(17)*params(2)*T(3)*y(43));
    residual(6) = (y(28)/y(26)) - (y(19)/y(18)+y(17)*params(2)*T(4)*y(44)/y(42));
residual(7) = (y(23)-T(5)*T(7))*(1-params(12))+params(12)*(y(23)-params(11));
    residual(8) = (y(24)) - (y(19)*params(7));
    residual(9) = (1) - (params(2)*y(25)^(params(6)-1)+(1-params(2))*y(26)^(1-params(6)));
    residual(10) = (y(29)) - (T(8)*y(13)+(1-params(2))*y(26)^(-params(6)));
    residual(11) = (y(19)) - (y(18)+y(24));
    residual(12) = (y(19)) - (y(20)/y(29));
    residual(13) = (log(y(17))) - ((1-params(5))*log(params(1))+params(5)*log(y(1))+x(1));
    residual(14) = (y(31)) - ((y(23)-params(11))*400);
    residual(15) = (y(30)) - (400*(y(25)-(steady_state(9))));
    residual(16) = (y(32)) - (100*(T(6)-1));
end
