function [y1,y2] = policy_functions(M_,dr1,dr2,...
    state_names,state_grid,risk_correction)
% POLICY_FUNCTIONS
% Evaluate first- and second-order Dynare decision rules
% conditional on specified lagged states and zero innovations.
%
% Inputs:
%   M_              Dynare model structure
%   dr1             First-order decision rule
%   dr2             Second-order decision rule
%   state_names     Names of states to vary
%   state_grid      State values relative to steady state
%                   Rows: states, columns: grid points
%   risk_correction Include second-order stochastic constant
%
% Outputs:
%   y1              First-order policy functions
%   y2              Second-order policy functions
%                   Rows: endogenous variables (declaration order)
%                   Columns: grid points

%% Default settings

if nargin < 6
    risk_correction = true;
end

state_names = string(state_names);
names = string(M_.endo_names);

ys = dr1.ys;

%% Identify predetermined state variables

% State indices in declaration order, arranged in DR state order
state_idx = dr1.order_var(...
    M_.nstatic+(1:M_.nspred));

state_idx2 = dr2.order_var(...
    M_.nstatic+(1:M_.nspred));

assert(isequal(state_idx(:),state_idx2(:)),...
    'State ordering differs across approximations.');

nstate = length(state_idx);
ngrid  = size(state_grid,2);
nendo  = M_.endo_nbr;

assert(size(state_grid,1) == numel(state_names),...
    'Each state must have one row in state_grid.');

assert(size(dr1.ghx,2) == nstate,...
    'Unexpected number of state variables.');

%% Construct state deviations

% All states initially at deterministic steady state
dx = zeros(nstate,ngrid);

for j = 1:numel(state_names)

    idx = find(names == state_names(j),1);

    assert(~isempty(idx),...
        'Variable %s not found.',state_names(j));

    pos = find(state_idx == idx,1);

    assert(~isempty(pos),...
        '%s is not a state variable.',state_names(j));

    % Convert relative state levels to absolute deviations
    dx(pos,:) = ys(idx)*(state_grid(j,:)-1);

end

%% First-order approximation

% Evaluate in decision-rule order
y1_dr = ys(dr1.order_var) + dr1.ghx*dx;

% Convert to declaration order
y1 = zeros(nendo,ngrid);
y1(dr1.order_var,:) = y1_dr;

%% Second-order approximation

% Constant and linear terms
y2_dr = ys(dr2.order_var) + dr2.ghx*dx;

% Constant correction for aggregate uncertainty
if risk_correction
    y2_dr = y2_dr + 0.5*dr2.ghs2(:);
end

% Quadratic terms
for j = 1:ngrid

    x = dx(:,j);

    y2_dr(:,j) = y2_dr(:,j) ...
        + 0.5*dr2.ghxx*kron(x,x);

end

% Convert to declaration order
y2 = zeros(nendo,ngrid);
y2(dr2.order_var,:) = y2_dr;

end