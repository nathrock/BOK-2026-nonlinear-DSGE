/*
 * This file replicates the model studied in:
 * Schmitt-Grohe, Stephanie and Uribe, Martin (2003): "Closing small open economy 
 * models", Journal of International Economics, 61, pp. 163-185.
 * 
 * It provides a replication code for the the debt elastic interest rate premium model (model 2 in the paper).
 *
 * Notes:
 * - This file has been tested with Dynare 4.4.3
 * - SGU on page 169 define the trade balance as 1-(c+i)/y. This in principle neglects the resource costs 
 *      imposed by capital adjustment costs (thanks to Sidney Caetano for pointing this out). The present mod-
 *      file therefore uses the correct definition     
 *          tb_y = 1-(c+i+(phi/2)*(k-k(-1))^2)/y;
 *      Note that this change does not affect any of the results presented in the paper, because they were obtained at first order
 *      and the first order derivative of this term is 0.
 * - Thanks go to Camilo Marchesini for spotting a mistake.
 *   
 * This implementation was written by Johannes Pfeifer. If you spot any mistakes, 
 * email me at jpfeifer@gmx.de.
 * Please note that the following copyright notice only applies to this Dynare 
 * implementation of the model.
 */

/*
 * Copyright (C) 2015-2023 Johannes Pfeifer
 *
 * This is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * It is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * For a copy of the GNU General Public License,
 * see <http://www.gnu.org/licenses/>.
 */

/*
 * Dec 2026: This was modified by Nathaniel A. Throckmorton (nat@wm.edu) to *   1)  *   1) Retain only Model 2 (debt-elastic interest rate premium).
 *   2) Express endogenous variables in levels rather than logs.
 *   3) Add parameter eta to control the curvature of the debt-elastic
 *      interest rate premium function.
 *   4) Add a macroprocessor switch between the original Canadian
 *      calibration and an alternative Korean calibration.
 *   5) Calibrate d_bar, psi_2, and eta using Korean data on net foreign
 *      debt and interest rate spreads.
 *   6) Remove the reporting of results from Table 3.
 *   7) Compute both first- and second-order approximations, using
 *      pruning for the second-order approximation.
 *   8) Store the decision rules and simulation options for each
 *      approximation for external computation of policy functions
 *      and impulse responses.
 */

var  c h y i k a lambda ${\lambda}$ util;  
varexo e;                                    
                                             
parameters  gamma ${\gamma}$
            omega ${\omega}$
            rho ${\rho}$
            sigma_tfp ${\sigma_{a}}$
            delta ${\delta}$
            psi_2 ${\psi_2}$
            alpha ${\alpha}$
            phi ${\phi}$
            r_bar ${\bar r}$
            d_bar ${\bar d}$
            eta ${\eta}$;
            
%Table 1
gamma  = 2; %risk aversion
omega  = 1.455; %Frisch-elasticity parameter
alpha  = 0.32; %capital share
phi    = 0.028; %capital adjustment cost parameter
r_bar  = 0.04; %world interest rate		
delta  = 0.1; %depreciation rate
rho    = 0.42; %autocorrelation TFP 
sigma_tfp = 0.0129; %standard deviation TFP

// Default calibration if not specified
@#ifndef CALIBRATION
    @#define CALIBRATION = "Canada"
@#endif

@#if CALIBRATION == "Canada"

    // SGU 2003, Table 2
    psi_2 = 0.000742;
    d_bar = 0.7442;
    eta   = 1;

@#elseif CALIBRATION == "Korea"
    // BOK mini-course example (annual calibration)

    // Analytical steady-state output
    kyss = alpha/(r_bar+delta);
    yhss = kyss^(alpha/(1-alpha));
    hss  = ((1-alpha)*yhss)^(1/(omega-1));
    yss  = yhss*hss;

    // Data and NLS estimates
    mean_debt = -0.1963;
    phi_hat   = 4.5305;
    gamma_hat = 3.1044;

    // Convert empirical estimates to annual DSGE units
    d_bar = yss*mean_debt;
    psi_2 = phi_hat/(100*yss)*exp(gamma_hat*mean_debt);
    eta   = gamma_hat/yss;

@#else

    @#error "Invalid calibration. Choose Canada or Korea."

@#endif

var d, tb_y, ca_y, r, riskpremium;
parameters beta ${\beta}$;

model;
    [name='Eq. (4), Evolution of debt']
    d = (1+r(-1))*d(-1)- y+c+i+(phi/2)*(k-k(-1))^2;
    [name='Eq. (5), Production function']
    y = a*(k(-1)^alpha)*(h^(1-alpha));
    [name='Eq. (6), Law of motion for capital']
    k = i+(1-delta)*k(-1); 

    [name='Eq. (24), Euler equation']
    lambda= beta*(1+r)*lambda(+1); 
    [name='Eq. (25), Definition marginal utility']
    lambda = (c-((h^omega)/omega))^(-gamma);  
    [name='Eq. (26), Labor FOC']
    ((c-((h^omega)/omega))^(-gamma))*(h^(omega-1))  = lambda*(1-alpha)*y/h; 
    [name='Eq. (27), Investment FOC']
    lambda*(1+phi*(k-k(-1))) = beta*lambda(+1)*(alpha*y(+1)/k+1-delta+phi*(k(+1)-k)); 
    [name='Eq. (14), Law of motion for TFP']
    log(a) = rho*log(a(-1))+sigma_tfp*e; 
    [name='Eq. (23), country interest rate']
    r = r_bar+riskpremium;
    [name='p. 171 below Eq. (28), definition risk premia']
    riskpremium = psi_2*(exp(eta*(d-d_bar))-1)/eta;

    [name='p. 169, Definition of trade balance to output ratio']
    tb_y = 1-((c+i+(phi/2)*(k-k(-1))^2)/y);
    ca_y = (1/y)*(d(-1)-d);                                   
    [name='Definition felicity function']    
    util=(((c-omega^(-1)*h^omega)^(1-gamma))-1)/(1-gamma);
end;

steady_state_model;
    beta = 1/(1+r_bar);
    r = r_bar;
    d = d_bar;
    a = 1;
    h = ((1-alpha)*(alpha/(r_bar+delta))^(alpha/(1-alpha)))^(1/(omega-1));
    k = h/(((r_bar+delta)/alpha)^(1/(1-alpha)));
    y = a*k^alpha*h^(1-alpha);
    i = delta*k;
    c = y-i-r_bar*d;
    tb_y = 1-(c+i)/y;
    ca_y = 0;
    riskpremium = 0;
    util = ((c-h^omega/omega)^(1-gamma)-1)/(1-gamma);
    lambda = (c-h^omega/omega)^(-gamma);
end;


resid;

check;
steady; 


shocks;
    var e; stderr 1;
end;

// First-order approximation
stoch_simul(order=1, irf=0, nograph, noprint);
dr1 = oo_.dr;
options1 = options_;

// Second-order approximation
stoch_simul(order=2, pruning, irf=0, nograph, noprint);
dr2 = oo_.dr;
options2 = options_;