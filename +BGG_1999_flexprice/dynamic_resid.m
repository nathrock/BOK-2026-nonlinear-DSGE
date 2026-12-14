function residual = dynamic_resid(T, y, x, params, steady_state, it_, T_flag)
% function residual = dynamic_resid(T, y, x, params, steady_state, it_, T_flag)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double   vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double   vector of endogenous variables in the order stored
%                                                     in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double   matrix of exogenous variables (in declaration order)
%                                                     for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double   vector of steady state values
%   params        [M_.param_nbr by 1]        double   vector of parameter values in declaration order
%   it_           scalar                     double   time period for exogenous variables for which
%                                                     to evaluate the model
%   T_flag        boolean                    boolean  flag saying whether or not to calculate temporary terms
%
% Output:
%   residual
%

if T_flag
    T = BGG_1999_flexprice.dynamic_resid_tt(T, y, x, params, steady_state, it_);
end
residual = zeros(35, 1);
    residual(1) = (1/y(8)) - (params(1)*y(18)/y(43));
    residual(2) = (y(11)) - (y(8)*params(6)/(1-y(10)));
    residual(3) = (y(13)) - (T(2)*T(3));
    residual(4) = (y(11)) - (y(13)*params(5)/y(10));
    residual(5) = (y(12)) - (y(13)*params(4));
    residual(6) = (y(14)) - (y(1)*(1-params(2))+y(17));
    residual(7) = (y(32)) - (y(1)*T(5));
    residual(8) = (y(16)) - (1+params(7)*(y(17)/y(1)-params(2)));
    residual(9) = (y(33)) - (T(4)*((y(17)/y(1))^2-params(2)^2));
    residual(10) = (y(15)) - ((y(33)+y(13)*params(3)/y(1)+(1-params(2))*y(16))/y(2));
    residual(11) = (y(20)) - (normcdf(T(7),0,1));
    residual(12) = (y(21)) - (normcdf(T(7)-y(6),0,1));
    residual(13) = (y(22)) - (y(21)+y(19)*(1-y(20)));
    residual(14) = (y(23)) - (1-y(20));
    residual(15) = (y(24)) - (T(12)/y(6));
    residual(16) = (y(25)) - (y(23)/(y(23)-y(24)*params(9)));
    residual(17) = (y(27)) - (y(1)*y(2)-y(4));
    residual(18) = (y(1)*y(2)*y(15)*(y(22)-y(21)*params(9))) - (y(27)*y(3));
    residual(19) = (0) - ((1-y(46))*y(44)/y(18)+y(47)*(y(44)*(y(46)-params(9)*y(45))/y(18)-1));
    residual(20) = (y(34)) - (y(1)*y(2)*y(15)*y(21)*params(9));
    residual(21) = (y(28)) - (y(1)*y(15)*y(2)-y(27)*y(3)-y(34));
    residual(22) = (y(26)) - (y(12)+y(28)*params(8));
    residual(23) = (y(9)) - (y(28)*(1-params(8)));
    residual(24) = (y(13)) - (y(34)+y(32)+y(17)+y(8)+y(9)+y(31));
    residual(25) = (log(y(29))) - (params(11)*log(y(5))+x(it_, 1));
    residual(26) = (log(T(8))) - (params(12)*log(T(9))+x(it_, 2));
    residual(27) = (log(T(10))) - (params(13)*log(T(11))+x(it_, 3));
    residual(28) = (y(36)) - (y(1)*y(2)*y(15)*y(19)/y(27));
    residual(29) = (y(37)) - (y(36)-y(3));
    residual(30) = (y(40)) - (y(34)/y(27));
    residual(31) = (y(35)) - (y(40));
    residual(32) = (y(38)) - (y(44)-y(18));
    residual(33) = (y(39)) - (y(44)/y(18));
    residual(34) = (y(41)) - (1-(1-y(20))^4);
    residual(35) = (y(42)) - (y(27)/(y(1)*y(2)));

end
