function residual = static_resid(T, y, x, params, T_flag)
% function residual = static_resid(T, y, x, params, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T         [#temp variables by 1]  double   vector of temporary terms to be filled by function
%   y         [M_.endo_nbr by 1]      double   vector of endogenous variables in declaration order
%   x         [M_.exo_nbr by 1]       double   vector of exogenous variables in declaration order
%   params    [M_.param_nbr by 1]     double   vector of parameter values in declaration order
%                                              to evaluate the model
%   T_flag    boolean                 boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   residual
%

if T_flag
    T = BGG_1999_flexprice.static_resid_tt(T, y, x, params);
end
residual = zeros(35, 1);
    residual(1) = (1/y(1)) - (params(1)*y(11)/y(1));
    residual(2) = (y(4)) - (y(1)*params(6)/(1-y(3)));
    residual(3) = (y(6)) - (T(4)*T(5));
    residual(4) = (y(4)) - (y(6)*params(5)/y(3));
    residual(5) = (y(5)) - (y(6)*params(4));
    residual(6) = (y(7)) - (y(7)*(1-params(2))+y(10));
    residual(7) = (y(25)) - (y(7)*T(7));
    residual(8) = (y(9)) - (1+params(7)*(y(10)/y(7)-params(2)));
    residual(9) = (y(26)) - (T(6)*((y(10)/y(7))^2-params(2)^2));
    residual(10) = (y(8)) - ((y(26)+y(6)*params(3)/y(7)+(1-params(2))*y(9))/y(9));
    residual(11) = (y(13)) - (normcdf(T(2),0,1));
    residual(12) = (y(14)) - (normcdf(T(2)-y(23),0,1));
    residual(13) = (y(15)) - (y(14)+y(12)*(1-y(13)));
    residual(14) = (y(16)) - (1-y(13));
    residual(15) = (y(17)) - (T(8)/y(23));
    residual(16) = (y(18)) - (y(16)/(y(16)-y(17)*params(9)));
    residual(17) = (y(20)) - (y(7)*y(9)-y(19));
    residual(18) = (y(7)*y(9)*y(8)*(y(15)-y(14)*params(9))) - (y(11)*y(20));
    residual(19) = (0) - (y(8)*(1-y(15))/y(11)+y(18)*(y(8)*(y(15)-y(14)*params(9))/y(11)-1));
    residual(20) = (y(27)) - (y(7)*y(9)*y(8)*y(14)*params(9));
    residual(21) = (y(21)) - (y(7)*y(9)*y(8)-y(11)*y(20)-y(27));
    residual(22) = (y(19)) - (y(5)+y(21)*params(8));
    residual(23) = (y(2)) - (y(21)*(1-params(8)));
    residual(24) = (y(6)) - (y(27)+y(25)+y(10)+y(1)+y(2)+y(24));
    residual(25) = (log(y(22))) - (log(y(22))*params(11)+x(1));
    residual(26) = (log(y(23)/params(10))) - (log(y(23)/params(10))*params(12)+x(2));
    residual(27) = (log(y(24)/params(18))) - (log(y(24)/params(18))*params(13)+x(3));
    residual(28) = (y(29)) - (y(7)*y(9)*y(12)*y(8)/y(20));
    residual(29) = (y(30)) - (y(29)-y(11));
    residual(30) = (y(33)) - (y(27)/y(20));
    residual(31) = (y(28)) - (y(33));
    residual(32) = (y(31)) - (y(8)-y(11));
    residual(33) = (y(32)) - (y(8)/y(11));
    residual(34) = (y(34)) - (1-(1-y(13))^4);
    residual(35) = (y(35)) - (y(20)/(y(7)*y(9)));

end
