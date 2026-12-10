
// Title: One sector model with friction and financial contract a la Bernanke, Gertler, Gilchrist (1999)
// 	Retrieved from https://forum.dynare.org/t/code-with-financial-accelerator/669/7 on Dec 2027
//  Originally authored by user poelser (Dec 2018)
//  Modified by Nathaniel A. Throckmorton (Dec 2027)
//  	1) Corrected timing on Bank: zero profit condition
//		2) 
//---------------------------------------------------------------------
// 1. Variable declaration 
//---------------------------------------------------------------------
var 
	C			//consumption
	L			//labor
	w			//wage rate
	Y			//output
	K			//capital stock
	Rk			//return on capital
	Q			//price of capital
	I			//investment
	B			//household borrowing (deposits if <0)
	R			//(risk-free) interest rate demanded by households
	omegabar	//cutoff
	EFP			//external finance premium
	G			//auxiliary variable
	F			//auxiliary variable
	N			//net worth
	walras		//GE variable (=0)
	;

predetermined_variables
	K
	N
	B
	Rk
	R
	;
//---------------------------------------------------------------------
// 2. Parameter declaration and calibration
//---------------------------------------------------------------------

parameters
	beta		//discount factor
	delta		//depreciation rate
	We			//household transfers to entrepreneurs to ensure positive net worth
	alpha		//output elasticity
	chi			//parameter for investment adjustment costs
	v			//probability that an entrepreneur will stay in business
	mu			//monitoring costs
	sigma		//standard deviation of idiosyncratic productivity shock
;
	beta = 0.99 ; //from CMR2010
	delta = 0.02 ;
	We = 1e-12 ;
	alpha = 0.36 ;
	chi = 0 ;
	v = 0.978 ; //from CMR2010
	mu = 0.94  ; //from CMR2010
	sigma = sqrt(0.06) ;  //from CMR2010


//---------------------------------------------------------------------
// 3. Model declaration
//---------------------------------------------------------------------
model ;
	//Household Euler
	R(+1) * beta = C(+1) / C;
	//Household Budget
	C = w * L + B(+1) - R * B + (1-v) * (Rk * Q(-1) * K - (R + mu * G * Rk * Q(-1) * K / (Q(-1) * K - N)) * (Q(-1) * K - N)) - We;
	//Household labor
	w = C / (1-L);

	//Capital Goods Producer: Capital Stock Accumulation
	K(+1) = (1-delta) * K + I;
	//Capital Goods Producer: Price of Capital
	Q = 1 + chi * (I / K - delta);

	//Entrepreneur: Production function
	Y = K^alpha * L^(1-alpha);
	//Entrepreneur: Return on capital
	Rk = (alpha * Y / K + Q * (1-delta))/Q(-1);
	//Entrepreneur: wage
	w = (1-alpha) * Y / L;
	//Entrepreneur: Net worth
	N(+1) = v * (Rk * Q(-1) * K - (R + mu * G * Rk * Q(-1) * K / (Q(-1) * K - N)) * (Q(-1) * K - N)) + We;

	//Bank: zero profit condition
	%0 = (omegabar * (1 - F) + (1 - mu) * G) * Rk(+1) / R(+1) * Q * K(+1) / N(+1) - (Q * K(+1) / N(+1) - 1);
	0 = (omegabar * (1-F) + (1-mu)*G)
		* Rk * Q(-1) * K
		- R * (Q(-1)*K-N);
	//Bank: financial contract to Entrepreneur
	0 = (1 - (omegabar * (1 - F) + G)) * Rk(+1) / R(+1) + (1 - F) / (1 - F - omegabar * mu * (normpdf((log(omegabar) + sigma^2/2)  / sigma)/ omegabar  / sigma)) * ((omegabar * (1 - F) + (1 - mu) * G) * Rk(+1) / R(+1) - 1);

	//Auxiliary var
	G = normcdf(((log(omegabar)+sigma^2/2)/sigma) - sigma);
	F = normcdf((log(omegabar)+sigma^2/2)/sigma);

	// Monitoring cost per unit of borrowing
	monitoring_spread = mu*G*Rk*Q(-1)*K
						/(Q(-1)*K-N);

	// Contractual lending rate
	Z = omegabar*Rk*Q(-1)*K
		/(Q(-1)*K-N);

	// Contractual lending spread
	loan_spread = Z-R;

	// Expected return on capital less risk-free rate
	capital_spread = Rk(+1)-R(+1);

	// External finance premium (ratio)
	premium = Rk(+1)/R(+1);

	//Equilibrium
	Y + walras = C + I + EFP * (Q(-1) * K - N);
	0 = B(+1) + (Q * K(+1) - N(+1));
end ;

//---------------------------------------------------------------------
// 4. Initial values and steady state
//---------------------------------------------------------------------

initval;
	C = 1.27625 ;
	L = 0.443543 ;
	w = 2.29354 ;
	Y = 1.5895 ;
	K = 15.372 ;
	Rk = 1.01722 ;
	Q = 1 ;
	I = 0.30744 ;
	B = -7.00499 ;
	R = 1.0101 ;
	omegabar = 0.452905 ;
	EFP = 0.00082936 ;
	G = 0.000395254 ;
	F = 0.000931806 ;
	N = 8.367 ;
	walras = -1.70136e-010 ;
end ;

steady ;
%endo_names=M_.endo_names;
%check;
%model_diagnostics;