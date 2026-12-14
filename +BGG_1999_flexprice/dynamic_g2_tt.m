function T = dynamic_g2_tt(T, y, x, params, steady_state, it_)
% function T = dynamic_g2_tt(T, y, x, params, steady_state, it_)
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

assert(length(T) >= 35);

T = BGG_1999_flexprice.dynamic_g1_tt(T, y, x, params, steady_state, it_);

T(30) = (-((-y(17))*(y(1)+y(1))))/(y(1)*y(1)*y(1)*y(1));
T(31) = (-1)/(y(19)*y(19))/y(6);
T(32) = (-(1/y(19)))/(y(6)*y(6));
T(33) = T(23)*(-(T(7)*T(27)+T(7)*T(27)))/2/2.506628274631;
T(34) = (y(6)*y(6)*y(6)-(y(6)*y(6)-T(6))*(y(6)+y(6)))/(y(6)*y(6)*y(6)*y(6));
T(35) = T(25)*(-((T(7)-y(6))*(T(27)-1)+(T(7)-y(6))*(T(27)-1)))/2/2.506628274631;

end
