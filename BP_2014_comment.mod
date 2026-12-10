/*
 * This file allows replicating the results of:
 * Benjamin Born and Johannes Pfeifer (2014): "Risk Matters: A comment", American Economic Review
 * 
 * It provides a full replication of the results of the paper.
 * 
 * Notes:
 * - This mod-file requires at least Dynare 5. The original version has been tested with Dynare 4.4.3 using Matlab 2013a and 2014b
 * - It uses the Matlab Econometrics Toolbox for HP-filtering
 * - For comparability, we follow Jes�s Fern�ndez-Villaverde, Pablo Guerr�n-Quintana, Juan F. Rubio-Ram�rez, 
 *      and Martin Uribe (2011): "Risk Matters" in their simulation approach, American Economic Review 101 
 *       (October 2011): 2530-2561.
 *   This in particular implies that:
 *      - Their pruning is used (implemented by Johannes Pfeifer in simult_FGRU.m)
 *      - The first period shock vector is always the same across all replications
 *      - The first entry of the simulated series is always the deterministic steady state
 *      - The last simulated entry for the first order shock term functions as the starting value of the next simulation run
 * - This pruning scheme is non-standard. To use the standard Andreasen et al. (2013)-pruning scheme, replace the calls to
 *      simult_FGRU.m with calls to simult_.m from Dynare (see the comments below)
 * - The runtime with 10000 simulation replications can be between 15 and 30 Minutes, depending on your computer
 *
 *
 * Copyright (C) 2013-14 Benjamin Born and Johannes Pfeifer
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
 * For a copy of the GNU General Public License, see <http://www.gnu.org/licenses/>.
 */

/*
* Dec 2026: This was modified by Nathaniel A. Throckmorton (nat@wm.edu) to 
*   1) remove all results after stoch_simul
*   2) default calibration to Brazil
*   3) use the Born and Pfeifer (2014) recalibrated parameters
*/

//define number of simulation repetitions
replications=10000;
estimation_replications=200;

//set country; you must not set more than one entry to 1
@#define Argentina = 0
@#define Ecuador = 0
@#define Venezuela = 0
@#define Brazil = 1
    
//set this to 1 for the recalibrated model and to 0 to use the original calibration      
@#define recalibration = 1
        
//set this to 1 to estimate the model after running the simulations
@#define estimation = 0



//define strings for save name
@#if recalibration == 1
    end_save_string='recalibration';
@# else
    end_save_string='replication';
@# endif

//******************************Dynare definitions************************************************

var sigma_r sigma_tb eps_r eps_tb X  D K lambda C H Y  I phi r NX NX_Y CA CA_Y NX_Y_quarterly;
varexo u_x u_tb u_r u_sigma_tb u_sigma_r;

predetermined_variables K D; //define predetermined variables

parameters r_bar rho_eps_r sigma_r_bar rho_sigma_r eta_r 
           rho_eps_tb sigma_tb_bar rho_sigma_tb eta_tb
            delta alppha nu rho_x betta
            Phi phipar sigma_x D_bar thetheta eta;

//******************************Dynare parameter initialization************************************************

// Calibration from Table 4 of FGRU
rho_eps_tb=0.95;
sigma_tb_bar=-8.06;     //8.05 in paper, but 8.06 in code
rho_sigma_tb=0.94;
eta_tb=0.13;
nu=5;                   //inverse of the elasticity of intertemporal substitution
eta=1000;               //elasticity of labor to wages
delta=0.014;            //depreciation
alppha = 0.32;          //capital income share
rho_x=0.95;             //autocorrelation TFP


@#if Argentina == 1 
    country_string='Argentina';
    // Calibration from Table 3
    rho_eps_r=0.97;
    sigma_r_bar=-5.71;
    rho_sigma_r=0.94; 
    eta_r=0.46;

    r_bar=log(0.02);
    betta = 1/(1+exp(r_bar));   //discount factor

    @#if recalibration == 0 
        //original calibration
        Phi=0.001; %debt elasticity
        D_bar= 4; % steady state debt
        phipar=95; % capital adjustment costs
        sigma_x=log(0.015); 
    @# else
        //Recalibration from Born/Pfeifer's Table 
        sigma_x=-3.21695494786718;
        phipar=47.8376372268423;
        D_bar= 18.8015551328765;
        Phi=log(1.00059258914564);
    @# endif
@# endif

@#if Ecuador == 1 
    country_string='Ecuador';
    // Calibration from Table 3
    rho_eps_r=0.95;
    sigma_r_bar=-6.06;
    rho_sigma_r=0.96; 
    eta_r=0.35;

    // Calibration from Table 6 //
    r_bar=log(0.011);
    betta = 1/(1+exp(r_bar)); %discount factor

    @#if recalibration == 0 
        //original calibration
        Phi=0.001; %debt elasticity
        D_bar= 13; % steady state debt
        phipar=35; % capital adjustment costs
        sigma_x=log(0.0055); 
    @# else
        sigma_x=-4.48184679235884; 
        phipar=18.9815814953814; % capital adjustment costs
        D_bar= 26.3037546297346; % steady state debt
        Phi=log(1.00015105501358); %debt elasticity
    @# endif
@# endif


@#if Venezuela == 1 
    country_string='Venezuela';
    // Calibration from Table 3
    rho_eps_r=0.94;
    sigma_r_bar=-6.88;
    rho_sigma_r=0.91; 
    eta_r=0.32;

    // Calibration from Table 6 //
    r_bar=log(0.007);
    betta = 1/(1+exp(r_bar)); %discount factor

    @#if recalibration == 0 
        //original calibration
        Phi=5e-4; %debt elasticity
        D_bar= 22; % steady state debt
        phipar=12; % capital adjustment costs
        sigma_x=log(0.013); 
    @# else
        sigma_x=-3.19414337673133; 
        phipar=5.08058763451490; % capital adjustment costs
        D_bar= 21.4624425882826; % steady state debt
        Phi=log(22026.4657954966); %debt elasticity
    @# endif
@# endif


@#if Brazil == 1 
    country_string='Brazil';
    // Calibration from Table 3
    rho_eps_r=0.95;
    sigma_r_bar=-6.97;
    rho_sigma_r=0.95; 
    eta_r=0.28;

    // Calibration from Table 6 //
    r_bar=log(0.007);
    betta = 1/(1+exp(r_bar)); %discount factor

    @#if recalibration == 0 
        //original calibration
        Phi=5e-4; %debt elasticity
        D_bar= 3; % steady state debt
        phipar=50; % capital adjustment costs
        sigma_x=log(0.013); 
    @# else
        sigma_x=-3.18192192158336; 
        phipar=101.055881220935; % capital adjustment costs
        D_bar= 0.553728179249502; % steady state debt
        Phi=log(5.40237854463379); %debt elasticity
    @# endif
@# endif



thetheta=1; //normalization parameter from FGRU; unspecified in their manuscript and extracted from their code

//******************************Dynare model equations************************************************
model;
(exp(C))^-nu=exp(lambda);
exp(lambda)/(1+r)=exp(lambda)*Phi*((D(+1))-D_bar)+betta*exp(lambda(+1));
-exp(phi)+betta*((1-delta)*exp(phi(+1))+alppha*exp(Y(+1))/exp(K(+1))*exp(lambda(+1)))=0;
thetheta*exp(H)^eta=(1-alppha)*exp(Y)/exp(H)*exp(lambda);
exp(phi)*(1-phipar/2*((exp(I)-exp(I(-1)))/exp(I(-1)))^2-phipar*exp(I)/exp(I(-1))*((exp(I)-exp(I(-1)))/exp(I(-1))))+betta*exp(phi(+1))*phipar*(exp(I(+1))/exp(I))^2*((exp(I(+1))-exp(I))/exp(I))=exp(lambda);

exp(Y)=exp(K)^alppha*(exp(X)*exp(H))^(1-alppha);
X=rho_x*X(-1)+exp(sigma_x)*u_x;
exp(K(+1))=(1-delta)*exp(K)+(1-phipar/2*(exp(I)/exp(I(-1))-1)^2)*exp(I);
NX=exp(Y)-exp(C)-exp(I);
NX_Y=NX/exp(Y);
CA=D-D(+1);
CA_Y=CA/exp(Y);
NX_Y_quarterly=(NX+NX(-1)+NX(-2))/(exp(Y)+exp(Y(-1))+exp(Y(-2)));
exp(Y)-exp(C)-exp(I)=(D)-(D(+1))/(1+r)+Phi/2*((D(+1))-D_bar)^2;
r=exp(r_bar)+eps_tb+eps_r;
eps_tb=rho_eps_tb*eps_tb(-1)+exp(sigma_tb)*u_tb;   
sigma_tb=(1-rho_sigma_tb)*sigma_tb_bar+rho_sigma_tb*sigma_tb(-1)+eta_tb*u_sigma_tb;
eps_r=rho_eps_r*eps_r(-1)+exp(sigma_r)*u_r;   
sigma_r=(1-rho_sigma_r)*sigma_r_bar+rho_sigma_r*sigma_r(-1)+eta_r*u_sigma_r;
end;


//******************************Initial values for steady state computation******************************************
initval;
sigma_tb=sigma_tb_bar;
sigma_r=sigma_r_bar;
eps_r=0;
eps_tb=0;
D=D_bar;

% steady states taken from FGRU Mathematica code
C=0.8779486025329908;
K=3.293280327636415;
lambda=-4.389743012664954;
H=-0.0037203652717462993;
phi=-4.389743012664954;
I=-0.9754176217303792;
Y=1.0513198564588924;
r=exp(r_bar);
NX=exp(Y)-exp(C)-exp(I); 
NX_Y=NX/exp(Y);
NX_Y_quarterly=NX_Y;
CA=0;
CA_Y=0;
end;

//******************************Set covariance matrix of structural shocks to identity**************************************
shocks;
var u_x; stderr 1;
var u_r; stderr 1;
var u_tb; stderr 1;
var u_sigma_tb; stderr 1;
var u_sigma_r; stderr 1;
end;

//******************************Compute steady state**************************************
options_.solve_tolf=1E-12;
steady(solve_algo=3);
check;

//get decision rules at order 3;
stoch_simul(order=3,pruning,periods=0,irf=0,nofunctions);