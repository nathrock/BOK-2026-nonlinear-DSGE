function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(10, 1);
end
[T_order, T] = BGG_1999.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(16, 1);
    residual(1) = (params(1)*y(26)) - (y(33)/y(17));
    residual(2) = (y(17)) - (y(19)*y(18)+y(25)-y(10)*y(9)+(1-params(6))*T(8)-params(3));
    residual(3) = (y(19)) - (y(17)/(1-y(18)));
    residual(4) = (y(21)) - (y(24)+(1-params(2))*y(5));
    residual(5) = (y(23)) - (1+params(5)*(y(24)/y(5)-params(2)));
    residual(6) = (y(20)) - (T(1)*T(9));
    residual(7) = (y(6)) - (((1-params(2))*y(23)+y(20)*params(4)/y(5))/y(7));
    residual(8) = (y(19)) - (y(20)*(1-params(4))/y(18));
    residual(9) = (y(31)) - (params(3)+params(6)*T(8));
    residual(10) = (0) - (y(21)*y(23)*T(10)/y(31)-(y(21)*y(23)/y(31)-1));
    residual(11) = (0) - (y(22)*(1-(y(29)+y(27)*(1-y(30))))/y(26)+T(5)*(T(10)-1));
    residual(12) = (y(29)) - (normcdf(T(2)-params(8),0,1));
    residual(13) = (y(30)) - (normcdf(T(2),0,1));
    residual(14) = (y(28)) - (y(5)*y(7)*params(7)*y(29)*y(6)/T(6));
    residual(15) = (y(20)+y(32)) - (y(17)+y(24)+y(28)*T(6));
    residual(16) = (0) - (y(25)+y(21)*y(23)-y(31));
end
