/*
 * Bernstein, Plante, Richter and Throckmorton (2024):
 * A Simple Explanation of Countercyclical Uncertainty.
 * DMP model: BPRT-DMP-Model.pdf, Section 3, pp. 5-6.
 * Dec 2026: Dynare implementation for the BOK mini-course.
 * 1) Equations (3.1)-(3.21) in levels, with analytical steady state.
 * 2) Default to the smooth interior regime for perturbation.
 * 3) Include first-, second-, and third-order solutions and simulations.
 * 4) Use exact structural parameters from the original replication code,
 *    with deterministic steady states verified to machine precision.
 * 5) Include a macro switch (LARGE_SV) for the volatility calibration:
 *      LARGE_SV = 0: Estimated parameters used in Figure 2 (default).
 *      LARGE_SV = 1: Counterfactual calibration with large volatility
 *                    shocks and recalibrated steady-state TFP volatility.
 */

@#define INTERIOR = 1
@#define LARGE_SV = 0

var n ${n}$ theta ${\theta}$ M ${M}$ m ${m}$ f ${f}$ q ${q}$
    c ${c}$ y ${y}$ v ${v}$ u ${u}$ us ${u^s}$ w ${w}$
    wf ${w_f}$ x ${x}$ sigma_a ${\sigma_a}$ a ${a}$ mu ${\mu}$
    lambda_v ${\lambda_v}$ i ${i}$ k ${k}$ rk ${r^k}$;

varexo e_a e_sv;

parameters beta gamma alpha delta nu a1 a2
           s_bar chi phi xi eta b kappa b_share
           a_bar u_bar f_bar q_bar sigma_a_bar rho_a rho_sv sigma_sv;

// Monthly calibration: Bernstein et al. (2024), Figure 2

// Preferences and production
beta = 0.998330547813691;
gamma = 1;
alpha = 0.388800000000000;
delta = 0.007900000000000;
nu = 5.415252664635110;

// Labor market
s_bar = 0.032800000000000;
phi = 0.494035576136472;
eta = 0.146515218553981;
b_share = 0.937995685227401;
u_bar = 0.056865291003781;
f_bar = 0.419377230859696;
q_bar = 0.330567049917830;

// TFP process
a_bar = 1;
rho_a = 0.923926200523841;
rho_sv = 0.943766451733812;
@#if LARGE_SV == 1
    // Section V.C: Large volatility shocks
    sigma_a_bar = 0.003223;
    sigma_sv = 0.3543;
@#else
    // Estimated calibration: Figure 2
    sigma_a_bar = 0.010457761722279;
    sigma_sv = 0.014861418567847;
@#endif

// Derived parameters
a1 = delta/(1-nu);
a2 = delta^(1/nu);
xi = q_bar^(1-phi)*f_bar^phi;
chi = ((1-u_bar)*s_bar-f_bar*u_bar)/((1-u_bar)*s_bar*f_bar);
// Initial values; recalculated in steady_state_model.
b = b_share*a_bar^(1/(1-alpha))*(1-alpha)*(alpha/(1/beta+delta-1))^(alpha/(1-alpha));
kappa = q_bar*(1-eta)*(b/b_share-b)/(1-beta*(1-s_bar)+beta*(1-chi*s_bar)*eta*f_bar);

model;
    [name='Eq. (3.1), Vacancies']
    @#if INTERIOR == 1
        v = mu^2;
    @#else
        v = max(0,mu)^2;
    @#endif
    [name='Eq. (3.2), Vacancy constraint multiplier']
    @#if INTERIOR == 1
        lambda_v = 0;
    @#else
        lambda_v = max(0,-mu)^2;
    @#endif
    [name='Eq. (3.3), Employment dynamics']
    n = (1-s_bar)*n(-1)+m;
    [name='Eq. (3.4), Unemployment']
    u = 1-n;
    [name='Eq. (3.5), Searching workers']
    us = u(-1)+chi*s_bar*n(-1);
    [name='Eq. (3.6), Labor market tightness']
    theta = v/us;
    [name='Eq. (3.7), Matching function']
    M = xi*us^phi*v^(1-phi);
    [name='Eq. (3.8), Actual matches']
    @#if INTERIOR == 1
        m = M;
    @#else
        m = min(min(M,us),v);
    @#endif
    [name='Eq. (3.9), Job filling probability']
    q = m/v;
    [name='Eq. (3.10), Job finding probability']
    f = m/us;
    [name='Eq. (3.11), Nash wage']
    w = eta*(wf+kappa*(1-chi*s_bar)*x(+1)*theta(+1))+(1-eta)*b;
    [name='Eq. (3.12), Vacancy creation']
    (kappa-lambda_v)/q = wf-w+(1-s_bar)*x(+1)*(kappa-lambda_v(+1))/q(+1);
    [name='Eq. (3.13), Production function']
    y = a*k(-1)^alpha*n^(1-alpha);
    [name='Eq. (3.14), Resource constraint']
    c+i+kappa*v = y;
    [name='Eq. (3.15), Stochastic discount factor']
    x = beta*(c(-1)/c)^gamma;
    [name='Eq. (3.16), Investment Euler equation']
    (i/k(-1))^(1/nu)/a2 = x(+1)*(rk(+1)+(i(+1)/k)^(1/nu)*(1-delta+a1)/a2+(i(+1)/k)/(nu-1));
    [name='Eq. (3.17), Capital accumulation']
    k = (1-delta)*k(-1)+(a1+a2/(1-1/nu)*(i/k(-1))^(1-1/nu))*k(-1);
    [name='Eq. (3.18), Rental rate of capital']
    rk = alpha*y/k(-1);
    [name='Eq. (3.19), Marginal product of labor']
    wf = (1-alpha)*y/n;
    [name='TFP process']
    log(a) = (1-rho_a)*log(a_bar) + rho_a*log(a(-1)) + sigma_a(-1)*e_a;
    [name='TFP stochastic volatility']
    log(sigma_a) = (1-rho_sv)*log(sigma_a_bar) + rho_sv*log(sigma_a(-1)) + sigma_sv*e_sv;
end;

steady_state_model;
    a1 = delta/(1-nu);
    a2 = delta^(1/nu);
    a = a_bar;
    sigma_a = sigma_a_bar;
    q = q_bar;
    f = f_bar;
    u = u_bar;
    xi = q^(1-phi)*f^phi;
    theta = f/q;
    chi = ((1-u)*s_bar-f*u)/((1-u)*s_bar*f);
    n = 1-u;
    v = theta*s_bar/(s_bar+(1-chi*s_bar)*f);
    us = v/theta;
    m = q*v;
    M = m;
    mu = sqrt(v);
    lambda_v = 0;
    rk = 1/beta+delta-1;
    wf = a^(1/(1-alpha))*(1-alpha)*(alpha/rk)^(alpha/(1-alpha));
    y = wf*n/(1-alpha);
    k = alpha*y/rk;
    b = b_share*wf;
    kappa = q*(1-eta)*(wf-b)/(1-beta*(1-s_bar)+beta*(1-chi*s_bar)*eta*f);
    w = wf-(kappa/q)*(1-beta*(1-s_bar));
    i = delta*k;
    c = y-i-kappa*v;
    x = beta;
end;

steady;
resid;
check;

shocks;
    var e_a; stderr 1;
    var e_sv; stderr 1;
end;

set_dynare_seed(12345);
stoch_simul(order=1, periods=10000, drop=500, irf=0, nograph, noprint);
dr1 = oo_.dr;
options1 = options_;
sim1 = oo_.endo_simul;

set_dynare_seed(12345);
stoch_simul(order=2, pruning, periods=10000, drop=500, irf=0, nograph, noprint);
dr2 = oo_.dr;
options2 = options_;
sim2 = oo_.endo_simul;

set_dynare_seed(12345);
stoch_simul(order=3, k_order_solver, pruning, periods=10000, drop=500, irf=0, nograph, noprint);
dr3 = oo_.dr;
options3 = options_;
sim3 = oo_.endo_simul;
