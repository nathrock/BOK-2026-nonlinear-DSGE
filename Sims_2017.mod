/*
 * Eric Sims (2017), The Basics of Financial Constraints, Section 2.
 * https://sites.nd.edu/esims/files/2023/05/financial_constraint_2017.pdf
 * Dec 2026: OccBin adaptation for the nonlinear DSGE mini-course.
 * 1) Correct the missing q(+1) in the collateral return in equation (17).
 * 2) Allow the collateral constraint to bind occasionally.
 * 3) Set xi_bar = 0.059 for a binding reference steady state.
 * 4) Compare always-binding and OccBin impact responses over +/-5 s.d.
 * 5) Save simulation output; create figures in a separate MATLAB script.
 * All variables are in levels; shocks enter the log AR(1) processes.
 * Target: Dynare 7.1. Not executed in MATLAB/Dynare here.
 */

var c lambda w n mu r k a y invest xi q slack;
varexo e_a e_xi;
parameters beta alpha delta phi theta chi rho_a rho_xi sigma_a sigma_xi xi_bar;

beta = 0.99;
alpha = 1/3;
delta = 0.02;
phi = 4;
theta = 7.71;
chi = 1;
rho_a = 0.98;
rho_xi = 0.90;
sigma_a = 0.01;
sigma_xi = 0.01;
xi_bar = 0.059;

// k is end-of-period capital: Sims's K_{t+1}.
model;
    [name='Marginal utility']
    lambda = 1/c;
    [name='Labor supply']
    theta*n^chi = lambda*w;
    [name='Bond Euler equation']
    lambda = beta*lambda(+1)*(1+r);
    [name='Labor demand']
    w*(1+mu) = (1-alpha)*y/n;
    [name='Investment optimality']
    1 = q*(1-phi*(invest/k(-1)-delta));
    [name='Capital Euler equation']
    q = beta*lambda(+1)/lambda*(alpha*y(+1)/k
        + q(+1)*(1-delta-phi/2*(invest(+1)/k-delta)^2
        + phi*(invest(+1)/k-delta)*invest(+1)/k)
        + mu(+1)*xi(+1)*q(+1));
    [name='Production']
    y = a*k(-1)^alpha*n^(1-alpha);
    [name='Resource constraint']
    y = c+invest;
    [name='Capital accumulation']
    k = invest-phi/2*(invest/k(-1)-delta)^2*k(-1)+(1-delta)*k(-1);
    [name='Collateral slack']
    slack = xi*q*k(-1)-w*n;
    [name='Collateral regime', relax='unconstrained']
    slack = 0;
    [name='Collateral regime', bind='unconstrained']
    mu = 0;
    [name='Productivity process']
    log(a) = rho_a*log(a(-1))+e_a;
    [name='Collateral process']
    log(xi) = (1-rho_xi)*log(xi_bar)+rho_xi*log(xi(-1))+e_xi;
end;

// Binding reference regime; the alternative regime is economically slack.
steady_state_model;
    a = 1;
    xi = xi_bar;
    q = 1;
    r = 1/beta-1;
    mu = (1-alpha)*(r+delta)/xi-alpha;
    kn = (alpha/(r+delta-mu*xi))^(1/(1-alpha));
    n = ((1-alpha)*kn^alpha/((1+mu)*theta*(kn^alpha-delta*kn)))^(1/(1+chi));
    k = kn*n;
    y = k^alpha*n^(1-alpha);
    invest = delta*k;
    c = y-invest;
    lambda = 1/c;
    w = (1-alpha)*y/(n*(1+mu));
    slack = 0;
end;

occbin_constraints;
    name 'unconstrained';
    bind mu < -1e-8;
    relax slack < -1e-8;
end;

steady;
resid;
check;
assert(oo_.steady_state(strcmp(M_.endo_names,'mu')) > 0, 'Reference steady state must be binding');

shocks;
    var e_a; stderr sigma_a;
    var e_xi; stderr sigma_xi;
end;

// Each experiment is a separate one-time surprise from steady state.
// The linear solution holds the binding reference regime fixed.
// Store impact levels, not deviations; plot in the main MATLAB program.
@#define NGRID = 101
shock_grid = linspace(-5,5,@{NGRID});
impact_linear = zeros(@{NGRID},M_.endo_nbr);
impact_occbin = zeros(@{NGRID},M_.endo_nbr);

@#for j in 1:NGRID

    shocks(surprise, overwrite);
        var e_xi; periods 1; values ((@{j}-51)*sigma_xi/10);
    end;
    occbin_setup;
    occbin_solver(simul_periods=40, simul_check_ahead_periods=200);
    impact_linear(@{j},:) = oo_.occbin.simul.linear(1,:);
    impact_occbin(@{j},:) = oo_.occbin.simul.piecewise(1,:);

    // Store full IRFs for the asymmetry figure
    @#if j == NGRID
        results(1).linear = oo_.occbin.simul.linear;
        results(1).piecewise = oo_.occbin.simul.piecewise;
    @#elseif j == 1
        results(2).linear = oo_.occbin.simul.linear;
        results(2).piecewise = oo_.occbin.simul.piecewise;
    @#endif
@#endfor

endo_names = M_.endo_names;
steady_state = oo_.steady_state;
save('Sims_2017_Binding_results.mat', ...
     'shock_grid','impact_linear','impact_occbin', ...
     'endo_names','steady_state','results');