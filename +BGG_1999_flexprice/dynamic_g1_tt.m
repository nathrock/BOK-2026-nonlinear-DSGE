function T = dynamic_g1_tt(T, y, x, params, steady_state, it_)
% function T = dynamic_g1_tt(T, y, x, params, steady_state, it_)
%
% File created by Dynare Preprocessor from .mod file
%
% Inputs:
%   T             [#temp variables by 1]     double  vector of temporary terms to be filled by function
%   y             [#dynamic variables by 1]  double  vector of endogenous variables in the order stored
%                                                    in M_.lead_lag_incidence; see the Manual
%   x             [nperiods by M_.exo_nbr]   double  matrix of exogenous variables (in declaration order)
%                                                    for all simulation periods
%   steady_state  [M_.endo_nbr by 1]         double  vector of steady state values
%   params        [M_.param_nbr by 1]        double  vector of parameter values in declaration order
%   it_           scalar                     double  time period for exogenous variables for which
%                                                    to evaluate the model
%
% Output:
%   T           [#temp variables by 1]       double  vector of temporary terms
%

assert(length(T) >= 29);

T = BGG_1999_flexprice.dynamic_resid_tt(T, y, x, params, steady_state, it_);

T(13) = getPowerDeriv(y(10),params(5),1);
T(14) = getPowerDeriv(y(1),params(3),1);
T(15) = y(29)*T(14);
T(16) = (-y(17))/(y(1)*y(1));
T(17) = 2*(y(17)/y(1)-params(2));
T(18) = T(4)*T(16)*T(17);
T(19) = 2*y(17)/y(1);
T(20) = 1/y(1);
T(21) = T(4)*T(17)*T(20);
T(22) = 1/y(19)/y(6);
T(23) = exp((-(T(7)*T(7)))/2);
T(24) = T(23)/2.506628274631;
T(25) = exp((-((T(7)-y(6))*(T(7)-y(6))))/2);
T(26) = T(25)/2.506628274631;
T(27) = (y(6)*y(6)-T(6))/(y(6)*y(6));
T(28) = 1/params(10);
T(29) = 1/params(18);

end
