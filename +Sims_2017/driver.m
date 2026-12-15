%
% Status : main Dynare file
%
% Warning : this file is generated automatically by Dynare
%           from model file (.mod)

tic0 = tic;
% Define global variables.
global M_ options_ oo_ estim_params_ bayestopt_ dataset_ dataset_info estimation_info
options_ = [];
M_.fname = 'Sims_2017';
M_.dynare_version = '7.1';
oo_.dynare_version = '7.1';
options_.dynare_version = '7.1';
%
% Some global variables initialization
%
global_initialization;
M_.exo_names = cell(2,1);
M_.exo_names_tex = cell(2,1);
M_.exo_names_long = cell(2,1);
M_.exo_names(1) = {'e_a'};
M_.exo_names_tex(1) = {'e\_a'};
M_.exo_names_long(1) = {'e_a'};
M_.exo_names(2) = {'e_xi'};
M_.exo_names_tex(2) = {'e\_xi'};
M_.exo_names_long(2) = {'e_xi'};
M_.endo_names = cell(13,1);
M_.endo_names_tex = cell(13,1);
M_.endo_names_long = cell(13,1);
M_.endo_names(1) = {'c'};
M_.endo_names_tex(1) = {'c'};
M_.endo_names_long(1) = {'c'};
M_.endo_names(2) = {'lambda'};
M_.endo_names_tex(2) = {'lambda'};
M_.endo_names_long(2) = {'lambda'};
M_.endo_names(3) = {'w'};
M_.endo_names_tex(3) = {'w'};
M_.endo_names_long(3) = {'w'};
M_.endo_names(4) = {'n'};
M_.endo_names_tex(4) = {'n'};
M_.endo_names_long(4) = {'n'};
M_.endo_names(5) = {'mu'};
M_.endo_names_tex(5) = {'mu'};
M_.endo_names_long(5) = {'mu'};
M_.endo_names(6) = {'r'};
M_.endo_names_tex(6) = {'r'};
M_.endo_names_long(6) = {'r'};
M_.endo_names(7) = {'k'};
M_.endo_names_tex(7) = {'k'};
M_.endo_names_long(7) = {'k'};
M_.endo_names(8) = {'a'};
M_.endo_names_tex(8) = {'a'};
M_.endo_names_long(8) = {'a'};
M_.endo_names(9) = {'y'};
M_.endo_names_tex(9) = {'y'};
M_.endo_names_long(9) = {'y'};
M_.endo_names(10) = {'invest'};
M_.endo_names_tex(10) = {'invest'};
M_.endo_names_long(10) = {'invest'};
M_.endo_names(11) = {'xi'};
M_.endo_names_tex(11) = {'xi'};
M_.endo_names_long(11) = {'xi'};
M_.endo_names(12) = {'q'};
M_.endo_names_tex(12) = {'q'};
M_.endo_names_long(12) = {'q'};
M_.endo_names(13) = {'slack'};
M_.endo_names_tex(13) = {'slack'};
M_.endo_names_long(13) = {'slack'};
M_.endo_partitions = struct();
M_.param_names = cell(12,1);
M_.param_names_tex = cell(12,1);
M_.param_names_long = cell(12,1);
M_.param_names(1) = {'beta'};
M_.param_names_tex(1) = {'beta'};
M_.param_names_long(1) = {'beta'};
M_.param_names(2) = {'alpha'};
M_.param_names_tex(2) = {'alpha'};
M_.param_names_long(2) = {'alpha'};
M_.param_names(3) = {'delta'};
M_.param_names_tex(3) = {'delta'};
M_.param_names_long(3) = {'delta'};
M_.param_names(4) = {'phi'};
M_.param_names_tex(4) = {'phi'};
M_.param_names_long(4) = {'phi'};
M_.param_names(5) = {'theta'};
M_.param_names_tex(5) = {'theta'};
M_.param_names_long(5) = {'theta'};
M_.param_names(6) = {'chi'};
M_.param_names_tex(6) = {'chi'};
M_.param_names_long(6) = {'chi'};
M_.param_names(7) = {'rho_a'};
M_.param_names_tex(7) = {'rho\_a'};
M_.param_names_long(7) = {'rho_a'};
M_.param_names(8) = {'rho_xi'};
M_.param_names_tex(8) = {'rho\_xi'};
M_.param_names_long(8) = {'rho_xi'};
M_.param_names(9) = {'sigma_a'};
M_.param_names_tex(9) = {'sigma\_a'};
M_.param_names_long(9) = {'sigma_a'};
M_.param_names(10) = {'sigma_xi'};
M_.param_names_tex(10) = {'sigma\_xi'};
M_.param_names_long(10) = {'sigma_xi'};
M_.param_names(11) = {'xi_bar'};
M_.param_names_tex(11) = {'xi\_bar'};
M_.param_names_long(11) = {'xi_bar'};
M_.param_names(12) = {'occbin_unconstrained_bind'};
M_.param_names_tex(12) = {'occbin\_unconstrained\_bind'};
M_.param_names_long(12) = {'occbin_unconstrained_bind'};
M_.param_partitions = struct();
M_.exo_det_nbr = 0;
M_.exo_nbr = 2;
M_.endo_nbr = 13;
M_.param_nbr = 12;
M_.orig_endo_nbr = 13;
M_.aux_vars = [];
M_.heterogeneity_aggregates = {
};
M_.database = {};
M_.Sigma_e = zeros(2, 2);
M_.Correlation_matrix = eye(2, 2);
M_.Skew_e = zeros(0, 4);
M_.H = 0;
M_.Correlation_matrix_ME = 1;
M_.sigma_e_is_diagonal = true;
M_.det_shocks = struct([]);
M_.surprise_shocks = struct([]);
M_.learnt_shocks = struct([]);
M_.learnt_endval = struct([]);
M_.shock_paths = struct([]);
M_.heteroskedastic_shocks.Qvalue_orig = struct([]);
M_.heteroskedastic_shocks.Qscale_orig = struct([]);
M_.matched_irfs = {};
M_.matched_irfs_weights = {};
M_.perfect_foresight_controlled_paths = struct([]);
options_.linear = false;
options_.block = false;
options_.bytecode = false;
options_.use_dll = false;
options_.ramsey_policy = false;
options_.discretionary_policy = false;
M_.nonzero_hessian_eqs = [1 2 3 4 5 6 7 9 10 12 13];
M_.hessian_eq_zero = isempty(M_.nonzero_hessian_eqs);
M_.eq_nbr = 13;
M_.ramsey_orig_eq_nbr = 0;
M_.ramsey_orig_endo_nbr = 0;
M_.set_auxiliary_variables = exist(['./+' M_.fname '/set_auxiliary_variables.m'], 'file') == 2;
M_.epilogue_names = {};
M_.epilogue_var_list_ = {};
M_.orig_maximum_endo_lag = 1;
M_.orig_maximum_endo_lead = 1;
M_.orig_maximum_exo_lag = 0;
M_.orig_maximum_exo_lead = 0;
M_.orig_maximum_exo_det_lag = 0;
M_.orig_maximum_exo_det_lead = 0;
M_.orig_maximum_lag = 1;
M_.orig_maximum_lead = 1;
M_.orig_maximum_lag_with_diffs_expanded = 1;
M_.lead_lag_incidence = [
 0 4 0;
 0 5 17;
 0 6 0;
 0 7 0;
 0 8 18;
 0 9 0;
 1 10 0;
 2 11 0;
 0 12 19;
 0 13 20;
 3 14 21;
 0 15 22;
 0 16 0;]';
M_.nstatic = 5;
M_.nfwrd   = 5;
M_.npred   = 2;
M_.nboth   = 1;
M_.nsfwrd   = 6;
M_.nspred   = 3;
M_.ndynamic   = 8;
M_.dynamic_tmp_nbr = [8; 17; 0; 0; ];
M_.equations_tags = {
  1 , 'name' , 'Marginal utility' ;
  2 , 'name' , 'Labor supply' ;
  3 , 'name' , 'Bond Euler equation' ;
  4 , 'name' , 'Labor demand' ;
  5 , 'name' , 'Investment optimality' ;
  6 , 'name' , 'Capital Euler equation' ;
  7 , 'name' , 'Production' ;
  8 , 'name' , 'Resource constraint' ;
  9 , 'name' , 'Capital accumulation' ;
  10 , 'name' , 'Collateral slack' ;
  11 , 'dynamic' , '' ;
  11 , 'name' , 'Collateral regime' ;
  12 , 'name' , 'Productivity process' ;
  13 , 'name' , 'Collateral process' ;
};
M_.mapping.c.eqidx = [1 8 ];
M_.mapping.lambda.eqidx = [1 2 3 6 ];
M_.mapping.w.eqidx = [2 4 10 ];
M_.mapping.n.eqidx = [2 4 7 10 ];
M_.mapping.mu.eqidx = [4 6 11 ];
M_.mapping.r.eqidx = [3 ];
M_.mapping.k.eqidx = [5 6 7 9 10 ];
M_.mapping.a.eqidx = [7 12 ];
M_.mapping.y.eqidx = [4 6 7 8 ];
M_.mapping.invest.eqidx = [5 6 8 9 ];
M_.mapping.xi.eqidx = [6 10 13 ];
M_.mapping.q.eqidx = [5 6 10 ];
M_.mapping.slack.eqidx = [10 11 ];
M_.mapping.e_a.eqidx = [12 ];
M_.mapping.e_xi.eqidx = [13 ];
M_.static_and_dynamic_models_differ = true;
M_.has_external_function = false;
M_.block_structure.time_recursive = false;
M_.block_structure.block(1).Simulation_Type = 3;
M_.block_structure.block(1).endo_nbr = 1;
M_.block_structure.block(1).mfs = 1;
M_.block_structure.block(1).equation = [ 12];
M_.block_structure.block(1).variable = [ 8];
M_.block_structure.block(1).is_linear = false;
M_.block_structure.block(1).bytecode_jacob_cols_to_sparse = [0 1 ];
M_.block_structure.block(2).Simulation_Type = 3;
M_.block_structure.block(2).endo_nbr = 1;
M_.block_structure.block(2).mfs = 1;
M_.block_structure.block(2).equation = [ 13];
M_.block_structure.block(2).variable = [ 11];
M_.block_structure.block(2).is_linear = false;
M_.block_structure.block(2).bytecode_jacob_cols_to_sparse = [0 1 ];
M_.block_structure.block(3).Simulation_Type = 8;
M_.block_structure.block(3).endo_nbr = 10;
M_.block_structure.block(3).mfs = 10;
M_.block_structure.block(3).equation = [ 2 4 10 1 9 5 6 7 8 11];
M_.block_structure.block(3).variable = [ 3 4 13 1 7 12 2 9 10 5];
M_.block_structure.block(3).is_linear = false;
M_.block_structure.block(3).bytecode_jacob_cols_to_sparse = [5 11 12 13 14 15 16 17 18 19 20 26 27 28 29 30 ];
M_.block_structure.block(4).Simulation_Type = 3;
M_.block_structure.block(4).endo_nbr = 1;
M_.block_structure.block(4).mfs = 1;
M_.block_structure.block(4).equation = [ 3];
M_.block_structure.block(4).variable = [ 6];
M_.block_structure.block(4).is_linear = true;
M_.block_structure.block(4).bytecode_jacob_cols_to_sparse = [1 ];
M_.block_structure.block(1).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(1).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(1).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.block(2).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(2).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(2).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.block(3).g1_sparse_rowval = int32([3 5 6 8 1 2 3 1 2 3 8 3 10 4 9 5 7 3 6 7 1 4 7 2 8 9 5 6 9 2 10 7 7 7 7 7 ]);
M_.block_structure.block(3).g1_sparse_colval = int32([5 5 5 5 11 11 11 12 12 12 12 13 13 14 14 15 15 16 16 16 17 17 17 18 18 18 19 19 19 20 20 26 27 28 29 30 ]);
M_.block_structure.block(3).g1_sparse_colptr = int32([1 1 1 1 1 5 5 5 5 5 5 8 12 14 16 18 21 24 27 30 32 32 32 32 32 32 33 34 35 36 37 ]);
M_.block_structure.block(4).g1_sparse_rowval = int32([1 ]);
M_.block_structure.block(4).g1_sparse_colval = int32([1 ]);
M_.block_structure.block(4).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure.variable_reordered = [ 8 11 3 4 13 1 7 12 2 9 10 5 6];
M_.block_structure.equation_reordered = [ 12 13 2 4 10 1 9 5 6 7 8 11 3];
M_.block_structure.incidence(1).lead_lag = -1;
M_.block_structure.incidence(1).sparse_IM = [
 5 7;
 7 7;
 9 7;
 10 7;
 12 8;
 13 11;
];
M_.block_structure.incidence(2).lead_lag = 0;
M_.block_structure.incidence(2).sparse_IM = [
 1 1;
 1 2;
 2 2;
 2 3;
 2 4;
 3 2;
 3 6;
 4 3;
 4 4;
 4 5;
 4 9;
 5 10;
 5 12;
 6 2;
 6 7;
 6 12;
 7 4;
 7 8;
 7 9;
 8 1;
 8 9;
 8 10;
 9 7;
 9 10;
 10 3;
 10 4;
 10 11;
 10 12;
 10 13;
 11 5;
 11 13;
 12 8;
 13 11;
];
M_.block_structure.incidence(3).lead_lag = 1;
M_.block_structure.incidence(3).sparse_IM = [
 3 2;
 6 2;
 6 5;
 6 9;
 6 10;
 6 11;
 6 12;
];
M_.block_structure.dyn_tmp_nbr = 4;
M_.maximum_lag = 1;
M_.maximum_lead = 1;
M_.maximum_endo_lag = 1;
M_.maximum_endo_lead = 1;
[~, ~, M_.state_var] = set_state_space(struct(), M_);
oo_.steady_state = zeros(13, 1);
M_.maximum_exo_lag = 0;
M_.maximum_exo_lead = 0;
oo_.exo_steady_state = zeros(2, 1);
M_.params = NaN(12, 1);
M_.endo_trends = struct('deflator', cell(13, 1), 'log_deflator', cell(13, 1), 'growth_factor', cell(13, 1), 'log_growth_factor', cell(13, 1));
M_.dynamic_g1_sparse_rowval = int32([5 7 9 10 12 13 1 8 1 2 3 6 2 4 10 2 4 7 10 4 11 3 6 9 7 12 4 7 8 5 8 9 10 13 5 6 10 10 11 3 6 6 6 6 6 6 12 13 ]);
M_.dynamic_g1_sparse_colval = int32([7 7 7 7 8 11 14 14 15 15 15 15 16 16 16 17 17 17 17 18 18 19 20 20 21 21 22 22 22 23 23 23 24 24 25 25 25 26 26 28 28 31 35 36 37 38 40 41 ]);
M_.dynamic_g1_sparse_colptr = int32([1 1 1 1 1 1 1 5 6 6 6 7 7 7 9 13 16 20 22 23 25 27 30 33 35 38 40 40 42 42 42 43 43 43 43 44 45 46 47 47 48 49 ]);
M_.dynamic_g2_sparse_indices = int32([1 14 14 ;
2 15 16 ;
2 17 17 ;
3 28 19 ;
4 16 18 ;
4 17 17 ;
4 17 22 ;
5 7 7 ;
5 7 23 ;
5 7 25 ;
5 23 25 ;
6 15 15 ;
6 15 28 ;
6 15 31 ;
6 15 20 ;
6 15 35 ;
6 15 36 ;
6 15 37 ;
6 15 38 ;
6 28 31 ;
6 28 20 ;
6 28 35 ;
6 28 36 ;
6 28 37 ;
6 28 38 ;
6 31 37 ;
6 31 38 ;
6 20 20 ;
6 20 35 ;
6 20 36 ;
6 20 38 ;
6 36 36 ;
6 36 38 ;
6 37 38 ;
7 17 17 ;
7 17 7 ;
7 17 21 ;
7 7 7 ;
7 7 21 ;
9 7 7 ;
9 7 23 ;
9 23 23 ;
10 16 17 ;
10 7 24 ;
10 7 25 ;
10 24 25 ;
12 8 8 ;
12 21 21 ;
13 11 11 ;
13 24 24 ;
]);
M_.lhs = {
'lambda'; 
'theta*n^chi'; 
'lambda'; 
'w*(1+mu)'; 
'1'; 
'q'; 
'y'; 
'y'; 
'k'; 
'slack'; 
'slack*(1-occbin_unconstrained_bind)+mu*occbin_unconstrained_bind'; 
'log(a)'; 
'log(xi)'; 
};
M_.dynamic_mcp_equations_reordering = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; ];
M_.static_tmp_nbr = [5; 2; 0; 0; ];
M_.block_structure_stat.block(1).Simulation_Type = 1;
M_.block_structure_stat.block(1).endo_nbr = 1;
M_.block_structure_stat.block(1).mfs = 1;
M_.block_structure_stat.block(1).equation = [ 11];
M_.block_structure_stat.block(1).variable = [ 13];
M_.block_structure_stat.block(2).Simulation_Type = 3;
M_.block_structure_stat.block(2).endo_nbr = 1;
M_.block_structure_stat.block(2).mfs = 1;
M_.block_structure_stat.block(2).equation = [ 12];
M_.block_structure_stat.block(2).variable = [ 8];
M_.block_structure_stat.block(3).Simulation_Type = 3;
M_.block_structure_stat.block(3).endo_nbr = 1;
M_.block_structure_stat.block(3).mfs = 1;
M_.block_structure_stat.block(3).equation = [ 13];
M_.block_structure_stat.block(3).variable = [ 11];
M_.block_structure_stat.block(4).Simulation_Type = 6;
M_.block_structure_stat.block(4).endo_nbr = 9;
M_.block_structure_stat.block(4).mfs = 9;
M_.block_structure_stat.block(4).equation = [ 4 5 6 7 8 9 10 1 2];
M_.block_structure_stat.block(4).variable = [ 5 10 12 9 1 7 4 2 3];
M_.block_structure_stat.block(5).Simulation_Type = 3;
M_.block_structure_stat.block(5).endo_nbr = 1;
M_.block_structure_stat.block(5).mfs = 1;
M_.block_structure_stat.block(5).equation = [ 3];
M_.block_structure_stat.block(5).variable = [ 6];
M_.block_structure_stat.variable_reordered = [ 13 8 11 5 10 12 9 1 7 4 2 3 6];
M_.block_structure_stat.equation_reordered = [ 11 12 13 4 5 6 7 8 9 10 1 2 3];
M_.block_structure_stat.incidence.sparse_IM = [
 1 1;
 1 2;
 2 2;
 2 3;
 2 4;
 3 2;
 3 6;
 4 3;
 4 4;
 4 5;
 4 9;
 5 7;
 5 10;
 5 12;
 6 5;
 6 7;
 6 9;
 6 10;
 6 11;
 6 12;
 7 4;
 7 7;
 7 8;
 7 9;
 8 1;
 8 9;
 8 10;
 9 7;
 9 10;
 10 3;
 10 4;
 10 7;
 10 11;
 10 12;
 10 13;
 11 13;
 12 8;
 13 11;
];
M_.block_structure_stat.tmp_nbr = 5;
M_.block_structure_stat.block(1).g1_sparse_rowval = int32([]);
M_.block_structure_stat.block(1).g1_sparse_colval = int32([]);
M_.block_structure_stat.block(1).g1_sparse_colptr = int32([]);
M_.block_structure_stat.block(2).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(2).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(3).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(3).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(3).g1_sparse_colptr = int32([1 2 ]);
M_.block_structure_stat.block(4).g1_sparse_rowval = int32([1 3 2 3 5 6 2 3 7 1 3 4 5 5 8 2 3 4 6 7 1 4 7 9 8 9 1 7 9 ]);
M_.block_structure_stat.block(4).g1_sparse_colval = int32([1 1 2 2 2 2 3 3 3 4 4 4 4 5 5 6 6 6 6 6 7 7 7 7 8 8 9 9 9 ]);
M_.block_structure_stat.block(4).g1_sparse_colptr = int32([1 3 7 10 14 16 21 25 27 30 ]);
M_.block_structure_stat.block(5).g1_sparse_rowval = int32([1 ]);
M_.block_structure_stat.block(5).g1_sparse_colval = int32([1 ]);
M_.block_structure_stat.block(5).g1_sparse_colptr = int32([1 2 ]);
M_.static_g1_sparse_rowval = int32([1 8 1 2 3 2 4 10 2 4 7 10 4 6 3 5 6 7 9 10 7 12 4 6 7 8 5 6 8 9 6 10 13 5 6 10 10 11 ]);
M_.static_g1_sparse_colval = int32([1 1 2 2 2 3 3 3 4 4 4 4 5 5 6 7 7 7 7 7 8 8 9 9 9 9 10 10 10 10 11 11 11 12 12 12 13 13 ]);
M_.static_g1_sparse_colptr = int32([1 3 6 9 13 15 16 21 23 27 31 34 37 39 ]);
M_.static_mcp_equations_reordering = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; ];
M_.params(1) = 0.99;
beta = M_.params(1);
M_.params(2) = 0.3333333333333333;
alpha = M_.params(2);
M_.params(3) = 0.02;
delta = M_.params(3);
M_.params(4) = 4;
phi = M_.params(4);
M_.params(5) = 7.71;
theta = M_.params(5);
M_.params(6) = 1;
chi = M_.params(6);
M_.params(7) = 0.98;
rho_a = M_.params(7);
M_.params(8) = 0.90;
rho_xi = M_.params(8);
M_.params(9) = 0.01;
sigma_a = M_.params(9);
M_.params(10) = 0.01;
sigma_xi = M_.params(10);
M_.params(11) = 0.059;
xi_bar = M_.params(11);
M_.params(12) = 0;
occbin_unconstrained_bind = M_.params(12);
M_.occbin.constraint_nbr = 1;
M_.occbin.pswitch = [
12 ];
options_.occbin = struct();
options_.occbin = occbin.set_default_options(options_.occbin, M_);
oo_.dr=set_state_space(oo_.dr,M_);
steady;
display_static_residuals(M_, options_, oo_);
oo_.dr.eigval = check(M_,options_,oo_);
assert(oo_.steady_state(strcmp(M_.endo_names,'mu')) > 0, 'Reference steady state must be binding');
%
% SHOCKS instructions
%
M_.Sigma_e(1, 1) = (M_.params(9))^2;
M_.Sigma_e(2, 2) = (M_.params(10))^2;
shock_grid = linspace(-5,5,101);
impact_linear = zeros(101,M_.endo_nbr);
impact_occbin = zeros(101,M_.endo_nbr);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-50)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(1,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(1,:) = oo_.occbin.simul.piecewise(1,:);
results(2).linear = oo_.occbin.simul.linear;
results(2).piecewise = oo_.occbin.simul.piecewise;
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-49)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(2,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(2,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-48)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(3,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(3,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-47)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(4,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(4,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-46)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(5,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(5,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-45)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(6,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(6,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-44)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(7,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(7,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-43)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(8,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(8,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-42)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(9,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(9,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-41)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(10,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(10,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-40)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(11,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(11,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-39)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(12,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(12,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-38)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(13,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(13,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-37)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(14,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(14,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-36)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(15,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(15,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-35)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(16,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(16,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-34)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(17,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(17,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-33)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(18,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(18,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-32)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(19,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(19,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-31)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(20,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(20,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-30)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(21,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(21,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-29)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(22,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(22,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-28)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(23,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(23,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-27)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(24,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(24,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-26)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(25,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(25,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-25)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(26,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(26,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-24)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(27,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(27,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-23)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(28,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(28,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-22)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(29,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(29,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-21)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(30,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(30,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-20)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(31,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(31,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-19)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(32,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(32,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-18)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(33,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(33,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-17)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(34,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(34,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-16)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(35,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(35,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-15)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(36,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(36,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-14)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(37,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(37,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-13)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(38,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(38,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-12)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(39,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(39,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-11)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(40,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(40,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-10)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(41,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(41,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-9)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(42,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(42,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-8)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(43,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(43,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-7)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(44,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(44,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-6)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(45,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(45,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-5)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(46,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(46,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-4)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(47,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(47,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-3)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(48,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(48,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*(-2)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(49,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(49,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',(-M_.params(10))/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(50,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(50,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',0);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(51,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(51,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(52,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(52,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',2*M_.params(10)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(53,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(53,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',3*M_.params(10)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(54,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(54,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',4*M_.params(10)/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(55,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(55,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*5/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(56,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(56,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*6/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(57,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(57,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*7/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(58,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(58,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*8/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(59,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(59,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*9/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(60,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(60,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10));
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(61,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(61,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*11/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(62,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(62,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*12/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(63,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(63,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*13/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(64,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(64,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*14/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(65,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(65,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*15/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(66,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(66,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*16/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(67,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(67,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*17/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(68,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(68,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*18/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(69,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(69,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*19/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(70,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(70,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*20/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(71,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(71,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*21/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(72,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(72,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*22/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(73,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(73,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*23/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(74,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(74,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*24/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(75,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(75,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*25/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(76,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(76,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*26/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(77,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(77,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*27/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(78,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(78,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*28/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(79,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(79,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*29/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(80,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(80,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*30/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(81,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(81,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*31/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(82,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(82,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*32/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(83,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(83,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*33/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(84,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(84,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*34/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(85,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(85,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*35/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(86,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(86,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*36/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(87,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(87,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*37/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(88,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(88,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*38/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(89,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(89,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*39/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(90,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(90,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*40/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(91,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(91,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*41/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(92,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(92,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*42/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(93,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(93,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*43/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(94,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(94,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*44/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(95,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(95,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*45/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(96,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(96,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*46/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(97,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(97,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*47/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(98,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(98,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*48/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(99,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(99,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*49/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(100,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(100,:) = oo_.occbin.simul.piecewise(1,:);
M_.surprise_shocks = [
struct('exo_id',2,'periods',1:1,'value',M_.params(10)*50/10);
];
options_occbin_ = struct();
[M_, options_] = occbin.setup(M_, options_, options_occbin_);
if ~isfield(options_,'occbin')
    options_.occbin = struct();
end
options_.occbin.simul.check_ahead_periods = 200;
options_.occbin.simul.periods = 40;
[oo_.dr, oo_.occbin.simul]= occbin.solver(M_, options_, oo_.dr , oo_.steady_state, oo_.exo_steady_state, oo_.exo_det_steady_state);
impact_linear(101,:) = oo_.occbin.simul.linear(1,:);
impact_occbin(101,:) = oo_.occbin.simul.piecewise(1,:);
results(1).linear = oo_.occbin.simul.linear;
results(1).piecewise = oo_.occbin.simul.piecewise;
endo_names = M_.endo_names;
steady_state = oo_.steady_state;
save('Sims_2017_Binding_results.mat', ...
     'shock_grid','impact_linear','impact_occbin', ...
     'endo_names','steady_state','results');


oo_.time = toc(tic0);
disp(['Total computing time : ' dynsec2hms(oo_.time) ]);
if ~exist([M_.dname filesep 'Output'],'dir')
    mkdir(M_.dname,'Output');
end
save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'oo_', 'M_', 'options_');
if exist('estim_params_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'estim_params_', '-append');
end
if exist('bayestopt_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'bayestopt_', '-append');
end
if exist('dataset_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'dataset_', '-append');
end
if exist('estimation_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'estimation_info', '-append');
end
if exist('dataset_info', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'dataset_info', '-append');
end
if exist('oo_recursive_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'oo_recursive_', '-append');
end
if exist('options_mom_', 'var') == 1
  save([M_.dname filesep 'Output' filesep 'Sims_2017_results.mat'], 'options_mom_', '-append');
end
disp('Note: 1 warning(s) encountered in the preprocessor')
if ~isempty(lastwarn)
  disp('Note: warning(s) encountered in MATLAB/Octave code')
end
