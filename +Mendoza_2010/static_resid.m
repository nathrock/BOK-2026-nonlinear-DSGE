function [residual, T_order, T] = static_resid(y, x, params, T_order, T)
if nargin < 5
    T_order = -1;
    T = NaN(4, 1);
end
[T_order, T] = Mendoza_2010.static_resid_tt(y, x, params, T_order, T);
residual = NaN(30, 1);
    residual(1) = (y(1)+y(2)+y(29)+y(15)/y(8)) - (y(15)+y(11)-params(10)*exp(y(18))*y(16)-(y(8)-1)*y(12));
    residual(2) = (1) - (y(6)+y(8)*params(2));
    residual(3) = (y(13)) - (params(2)*(1+y(7)-params(3))+y(13)*y(6)*params(14));
    residual(4) = (y(4)*(1+params(5))) - (T(1)^(-params(4)));
    residual(5) = (y(9)) - ((1+params(5))*params(12)*y(3)^(params(8)-1));
    residual(6) = (y(2)) - (params(3)*y(14));
    residual(7) = ((1+params(7)*(y(8)-1+y(8)*y(6)))*y(9)) - (params(6)*y(11)/y(3));
    residual(8) = (y(7)) - (params(1)*y(11)/y(14));
    residual(9) = (params(10)*exp(y(18))*(1+params(7)*(y(8)-1+y(8)*y(6)))) - ((1-params(1)-params(6))*y(11)/y(16));
    residual(10) = (y(6)) - (y(5)/y(4));
    residual(11) = (y(20)) - ((y(15)+y(8)*(y(12)*(-y(8))+y(14)*y(13)*params(14)))/y(10));
residual(12) = y(20);
    residual(13) = (y(8)) - ((1+params(13))*exp(y(19)));
    residual(14) = (y(11)) - (T(2)*T(3)*T(4));
    residual(15) = (y(10)) - (y(11)-params(10)*exp(y(18))*y(16));
    residual(16) = (y(12)) - (params(7)*(params(10)*exp(y(18))*y(16)+y(3)*y(9)));
    residual(17) = (y(13)) - (1);
    residual(18) = (y(29)) - (y(1)*params(5));
    residual(19) = (y(21)) - ((y(15)/y(8)-y(8)*y(12))/(y(13)*y(14)));
    residual(20) = (y(22)) - (y(15)/y(10));
    residual(21) = (y(23)) - (y(1)/y(10));
    residual(22) = (y(24)) - (y(2)/y(10));
    residual(23) = (y(25)) - (y(10)-y(1)-y(2)-y(29));
    residual(24) = (y(26)) - (y(25)/y(10));
residual(25) = y(27);
    residual(26) = (y(28)) - (y(27)/y(10));
    residual(27) = (y(30)) - (y(2));
    residual(28) = (y(17)) - (y(17)*params(15)+params(18)*x(1)+params(21)*x(3));
    residual(29) = (y(18)) - (y(18)*params(16)+params(19)*x(2));
    residual(30) = (y(19)) - (y(19)*params(17)+x(1)*params(21)+x(3)*params(20));
end
