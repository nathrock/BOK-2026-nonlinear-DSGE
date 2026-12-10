// Title: One sector model with friction and financial contract a la Bernanke, Gertler, Gilchrist (1999)
//   Retrieved from https://forum.dynare.org/t/code-with-financial-accelerator/669/7 on Dec 2027
//   Originally authored by user poelser (Dec 2018)
//   Modified by Nathaniel A. Throckmorton (Dec 2027)
//      1) Corrected timing of bank zero-profit condition under aggregate risk.
//      2) Corrected optimal contract FOC using state-contingent cutoff (Appendix A.3).
//      3) Separated contractual loan rate, capital return spread and monitoring costs.
//      4) Introduced consistent quadratic capital adjustment costs and capital rents.
//      5) Restored entrepreneurial consumption and entrepreneurial labor income.
//      6) Recalibrated financial parameters to BGG steady-state targets.
//      7) Added stationary TFP, government spending and idiosyncratic risk shocks.
//      8) Added analytical steady-state assignments, diagnostics and stochastic IRFs.
//      9) Removed redundant household budget and Walras slack; household budget
//          follows from market clearing, government budget and sectoral accounts.
//      10) Adopted standard Dynare end-of-period timing for K, N, R and sigma.
//
// Scope: real, closed economy; no nominal rigidities or currency risk premium.
// Dates and original attribution above are supplied by the user.
// BGG references: Handbook of Macroeconomics (1999), ch. 21, pp. 1341-1393.
// Timing: K, N, R and sigma at t apply to production/contracts at t+1.
// Rk, cutoff, default and equity at t are realized at t.

//---------------------------------------------------------------------
// 1. Variables
//---------------------------------------------------------------------
var C Ce L w We Y K Rk Q I R omegabar F G Gamma Gamma_prime G_prime
    lambda N D V A sigma Gov AC rentK MC EFP Z loan_spread
    capital_spread premium monitoring_spread default_annual leverage;
varexo eps_A eps_sigma eps_Gov;

//---------------------------------------------------------------------
// 2. Calibration (quarterly)
//---------------------------------------------------------------------
parameters beta delta alpha alpha_e alpha_h psi chi v mu sigma_ss
    rho_A rho_sigma rho_Gov gov_share L_ss omega_ss spread_ss;
beta = 0.99;
delta = 0.025;
alpha = 0.35;
alpha_e = 0.01;             // entrepreneurial labor share; entrepreneurial hours fixed at 1
alpha_h = 1-alpha-alpha_e;
L_ss = 0.25;                // log leisure implies Frisch elasticity (1-L)/L = 3
chi = 0.25/delta;           // elasticity of Q w.r.t. I/K is 0.25 at steady state
// Joint calibration: annual simple capital spread 2%, annual default 3%, K/N=2.
// Unlike BGG's reported variance 0.28, these parameters solve the explicit
// lognormal contract with the three targets in this flexible-price economy.
mu = 0.11612305434231392;
sigma_ss = 0.2716935504145332;  // standard deviation of log omega, not variance
v = 0.9788331572882832;
omega_ss = 0.4982519993850223;
spread_ss = 0.02/4;
psi = 3.9662816109896806;       // leisure weight calibrated to L_ss
rho_A = 0.95;                   // stationary teaching benchmark (BGG uses unit root)
rho_sigma = 0.90;               // illustrative, not estimated
rho_Gov = 0.95;
gov_share = 0.20;

//---------------------------------------------------------------------
// 3. Equilibrium conditions
//---------------------------------------------------------------------
model;
    // Household Euler: R is the known gross real deposit rate for t+1.
    1/C = beta*R/C(+1);
    w = psi*C/(1-L);

    // Competitive production; entrepreneurial labor fixed at unity (BGG 4.1, 4.6).
    Y = A*K(-1)^alpha*L^alpha_h;
    w = alpha_h*Y/L;
    We = alpha_e*Y;

    // Capital production with resource cost AC(I,K_old).
    // AC = chi/2*(I/K_old-delta)^2*K_old.
    K = (1-delta)*K(-1)+I;
    AC = chi/2*(I/K(-1)-delta)^2*K(-1);
    Q = 1+chi*(I/K(-1)-delta);
    // Rental payment for installed capital equals minus partial AC / partial K_old.
    rentK = chi/2*((I/K(-1))^2-delta^2);
    Rk = (alpha*Y/K(-1)+(1-delta)*Q+rentK)/Q(-1);

    // Idiosyncratic shock distribution: log omega ~ N(-sigma^2/2,sigma^2).
    // sigma(-1) is known when the contract for t is signed.
    # z = (log(omegabar)+sigma(-1)^2/2)/sigma(-1);
    F = normcdf(z);
    G = normcdf(z-sigma(-1));
    Gamma = G+omegabar*(1-F);
    Gamma_prime = 1-F;
    G_prime = normpdf(z)/sigma(-1);
    lambda = Gamma_prime/(Gamma_prime-mu*G_prime);

    // Bank zero profit holds in each realized aggregate state (BGG Appendix A.3).
    // The cutoff adjusts ex post; lenders receive the predetermined safe return.
    D = Q(-1)*K(-1)-N(-1);
    (Gamma-mu*G)*Rk*Q(-1)*K(-1) = R(-1)*D;

    // Optimal ex ante capital choice (BGG Appendix A.3).
    // Dynare takes the conditional expectation of the entire equation.
    0 = (1-Gamma(+1))*Rk(+1)/R
        + lambda(+1)*((Gamma(+1)-mu*G(+1))*Rk(+1)/R-1);

    // Entrepreneurial equity, net worth and consumption (BGG 4.7-4.8).
    MC = mu*G*Rk*Q(-1)*K(-1);
    V = Rk*Q(-1)*K(-1)-R(-1)*D-MC;
    N = v*V+We;
    Ce = (1-v)*V;

    // Aggregate resource constraint; government spending financed by lump-sum tax.
    Y = C+Ce+I+AC+MC+Gov;
    // Household deposits at t equal Q*K-N. No separate redundant budget equation.

    // Shock processes. Risk innovation at t changes dispersion of t+1 returns.
    log(A) = rho_A*log(A(-1))+eps_A;
    log(sigma/sigma_ss) = rho_sigma*log(sigma(-1)/sigma_ss)+eps_sigma;
    log(Gov/steady_state(Gov)) = rho_Gov*log(Gov(-1)/steady_state(Gov))+eps_Gov;

    // Interest rates and spreads (gross quarterly rates; no nominal rates).
    // Z is the realized state-contingent contractual rate for nondefaulting firms.
    Z = omegabar*Rk*Q(-1)*K(-1)/D;
    loan_spread = Z-R(-1);
    monitoring_spread = MC/D;
    EFP = monitoring_spread; // legacy name in original code; not BGG capital spread
    capital_spread = Rk(+1)-R;
    premium = Rk(+1)/R; // conditional expected capital return / safe rate
    // Annualized default probability assuming constant quarterly hazard.
    default_annual = 1-(1-F)^4;
    leverage = D/(Q(-1)*K(-1));
end;

//---------------------------------------------------------------------
// 4. Deterministic steady state
//---------------------------------------------------------------------
// Closed-form assignments for the calibrated benchmark. If changing financial
// parameters, recalibrate omega_ss, spread_ss, v and psi jointly or replace
// this block with a numerical steady-state solver.
steady_state_model;
    A = 1;
    sigma = sigma_ss;
    R = 1/beta;
    Rk = R+spread_ss;
    Q = 1;
    L = L_ss;
    K = ((alpha/(Rk-1+delta))*L^alpha_h)^(1/(1-alpha));
    Y = K^alpha*L^alpha_h;
    I = delta*K;
    AC = 0;
    rentK = 0;
    Gov = gov_share*Y;
    w = alpha_h*Y/L;
    We = alpha_e*Y;
    omegabar = omega_ss;
    F = normcdf((log(omegabar)+sigma^2/2)/sigma);
    G = normcdf((log(omegabar)+sigma^2/2)/sigma-sigma);
    Gamma = G+omegabar*(1-F);
    Gamma_prime = 1-F;
    G_prime = normpdf((log(omegabar)+sigma^2/2)/sigma)/sigma;
    lambda = Gamma_prime/(Gamma_prime-mu*G_prime);
    D = (Gamma-mu*G)*Rk*K/R;
    N = K-D;
    MC = mu*G*Rk*K;
    V = Rk*K-R*D-MC;
    Ce = (1-v)*V;
    C = Y-Ce-I-AC-MC-Gov;
    Z = omegabar*Rk*K/D;
    loan_spread = Z-R;
    monitoring_spread = MC/D;
    EFP = monitoring_spread;
    capital_spread = Rk-R;
    premium = Rk/R;
    default_annual = 1-(1-F)^4;
    leverage = D/K;
end;

steady;
resid;
check;
model_diagnostics;

//---------------------------------------------------------------------
// 5. Stochastic solution
//---------------------------------------------------------------------
shocks;
    var eps_sigma; stderr 0.05;
//    var eps_A; stderr 0.01;
//    var eps_Gov; stderr 0.01;
end;

// First order isolates the financial accelerator and risk-shock mechanism.
// For nonlinear risk corrections, try order=2 or order=3 with pruning after
// verifying determinacy and solution quality. Local solutions do not enforce
// global feasibility (positive debt, cutoff, and Gamma_prime-mu*G_prime).
stoch_simul(order=1,irf=40) sigma capital_spread I Q N Y;
// stoch_simul(order=3,pruning,irf=40) Y C I Q N capital_spread default_annual;