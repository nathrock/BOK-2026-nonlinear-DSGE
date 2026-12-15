function [residual, T_order, T] = dynamic_resid(y, x, params, steady_state, T_order, T)
if nargin < 6
    T_order = -1;
    T = NaN(9, 1);
end
[T_order, T] = Mendoza_2010.dynamic_resid_tt(y, x, params, steady_state, T_order, T);
residual = NaN(30, 1);
    residual(1) = (y(31)+y(32)+y(59)+y(45)/y(38)) - (y(15)+y(41)-params(10)*exp(y(48))*y(46)-(y(38)-1)*y(42));
    residual(2) = (1) - (y(36)+y(38)*params(2)*y(64)/y(34));
    residual(3) = (y(43)) - (T(1)*T(3)+y(43)*y(36)*params(14));
    residual(4) = (y(34)*(1+params(5))) - (T(4)^(-params(4)));
    residual(5) = (y(39)) - ((1+params(5))*params(12)*y(33)^(params(8)-1));
    residual(6) = (y(32)) - (params(3)*y(14)+(y(44)-y(14))*T(5));
    residual(7) = ((1+params(7)*(y(38)-1+y(38)*y(36)))*y(39)) - (params(6)*y(41)/y(33));
    residual(8) = (y(37)) - (params(1)*y(41)/y(14));
    residual(9) = (params(10)*exp(y(48))*(1+params(7)*(y(38)-1+y(38)*y(36)))) - ((1-params(1)-params(6))*y(41)/y(46));
    residual(10) = (y(36)) - (y(35)/y(34));
    residual(11) = (y(50)) - ((y(45)+y(38)*(y(42)*(-y(38))+y(44)*y(43)*params(14)))/y(40));
residual(12) = y(50)*(1-params(22))+y(36)*params(22);
    residual(13) = (y(38)) - ((1+params(13))*exp(y(49)));
    residual(14) = (y(41)) - (T(6)*T(7)*T(9));
    residual(15) = (y(40)) - (y(41)-params(10)*exp(y(48))*y(46));
    residual(16) = (y(42)) - (params(7)*(y(33)*y(39)+params(10)*exp(y(48))*y(46)));
    residual(17) = (y(43)) - (1+params(9)*(y(44)/y(14)-1));
    residual(18) = (y(59)) - (y(31)*params(5));
    residual(19) = (y(51)) - (T(8)/(y(43)*y(44)));
    residual(20) = (y(52)) - (y(45)/y(40));
    residual(21) = (y(53)) - (y(31)/y(40));
    residual(22) = (y(54)) - (y(32)/y(40));
    residual(23) = (y(55)) - (y(40)-y(31)-y(32)-y(59));
    residual(24) = (y(56)) - (y(55)/y(40));
    residual(25) = (y(57)) - (y(15)-y(45));
    residual(26) = (y(58)) - (y(57)/y(40));
    residual(27) = (y(60)) - (y(32)+y(45)-y(15));
    residual(28) = (y(47)) - (params(15)*y(17)+params(18)*x(1)+params(21)*x(3));
    residual(29) = (y(48)) - (params(16)*y(18)+params(19)*x(2));
    residual(30) = (y(49)) - (params(17)*y(19)+x(1)*params(21)+x(3)*params(20));
end
