clear;
close all;
clc;
saving = 1;

%% Initialize Dynare

dynare BP_2014_Comment.mod

%% Update Dynare options

options_.irf         = 60;
options_.replic      = 10000;
options_.nograph     = true;
options_.noprint     = true;
options_.irf_shocks  = {'u_sigma_r'};

%% Parameterizations

% Brazil and Argentina parameter values
sigma_r_bar_BRA = -6.97;
sigma_r_bar_ARG = -5.71;

Phi_BRA = log(5.40237854463379);
Phi_ARG = log(1.00059258914564);

% Rows: parameterizations
% Columns: sigma_r_bar, Phi
param_grid = [
    sigma_r_bar_BRA, Phi_BRA;
    sigma_r_bar_ARG, Phi_BRA;
    sigma_r_bar_BRA, Phi_ARG;
    sigma_r_bar_ARG, Phi_ARG
];

calib_names = {
    'Baseline';
    'High Risk';
    'Low Debt Costs';
    'High Risk and Low Debt Costs'
};

ncalib = size(param_grid,1);

%% Variables and shocks

var_names = {'Y','C','I','NX','sigma_r','H','D','K'};
var_titles = {'Output','Consumption','Investment','Net Exports', ...
    'Rate Volatility','Hours Worked','Foreign Debt','Capital Stock'};
var_units = {'% deviation','% deviation','% deviation', ...
    '\% of $\bar{Y}$','Annualized bp','% deviation', ...
    '\% of $\bar{D}$','% deviation'};

% Verify names against the model before solving
assert(all(ismember(var_names,M_.endo_names)), ...
    'Check variable names in var_names against M_.endo_names.');

shock_name = 'u_sigma_r';

nvar = length(var_names);
nperiods = options_.irf;

GIRF = nan(nvar,nperiods,ncalib);

%% Loop over parameterizations

for j = 1:ncalib

    fprintf('Solving calibration %d of %d: %s\n', ...
        j,ncalib,calib_names{j});

    % Update parameters
    set_param_value('sigma_r_bar',param_grid(j,1));
    set_param_value('Phi',param_grid(j,2));

    % Common random numbers across calibrations
    set_dynare_seed(1234);

    % Solve model and compute GIRFs
    [info,oo_,options_,M_] = ...
        stoch_simul(M_,options_,oo_,var_names);

    if info(1) ~= 0
        warning('Solution failed for calibration %d.',j);
        continue;
    end

    % Steady-state monthly output
    Y_ss = exp(oo_.dr.ys(strcmp(M_.endo_names,'Y')));

    D_ss = oo_.dr.ys(strcmp(M_.endo_names,'D'));
    sigma_r_ss = oo_.dr.ys(strcmp(M_.endo_names,'sigma_r'));

    % Store GIRFs
    for i = 1:nvar

        field = [var_names{i},'_',shock_name];

        if isfield(oo_.irfs,field)
            GIRF(i,:,j) = oo_.irfs.(field);
        end

        % Rescale responses
        if strcmp(var_names{i},'NX')
            GIRF(i,:,j) = 100*GIRF(i,:,j)/Y_ss;
        elseif strcmp(var_names{i},'sigma_r')
            % Convert log volatility GIRF to an approximate change in
            % the innovation SD, in annualized rate basis points.
            % Annualize rate units (12), not cumulative annual risk.
            GIRF(i,:,j) = 12*10000*exp(sigma_r_ss)*GIRF(i,:,j);
        elseif strcmp(var_names{i},'D')
            % Debt is in levels
            GIRF(i,:,j) = 100*GIRF(i,:,j)/D_ss;
        else
            % Y, C, I, H and K assumed to be in logs
            GIRF(i,:,j) = 100*GIRF(i,:,j);
        end

    end

end

%% Plot GIRFs

% Set default units to inches
set(0,'defaultfigureunits','inches');
% Set default font size to 8 points
set(0,'defaultaxesfontsize',8);

t = 0:nperiods-1;

line_styles = {'k-','b--','r-.','m-'};

figure('Position',[1 1 6 1.6]');
tiledlayout(1,4,'TileSpacing','compact','Padding','compact');

for i = 1:4

    nexttile;
    hold on;

    for j = 1:ncalib
        plot(t,GIRF(i,:,j),line_styles{j}, ...
            'LineWidth',1.5);
    end

    yline(0,'k:','HandleVisibility','off');

    title(var_titles{i});
    % xlabel('Months');
    xlim([0 nperiods-1]);
    xticks(0:12:nperiods-1);

    if i == 4
        ylabel('\% of $\bar{Y}$','Interpreter','latex');
    else
        ylabel('% deviation');
    end

    if i == 1
        lgd = legend(calib_names,'Orientation','horizontal');
        lgd.Layout.Tile = 'north';
    end

    box on;
    grid on;
    hold off;

end

% Save figure as pdf to figures subfolder
if saving
    exportgraphics(gcf,'figures/BP_2014_GIRFs.pdf', ...
        'ContentType','vector');
end

%% Plot transmission mechanism GIRFs

figure('Position',[1 1 6 1.6]);
tiledlayout(1,4,'TileSpacing','compact','Padding','compact');

for i = 5:8
    nexttile;
    hold on;

    for j = 1:ncalib
        plot(t,GIRF(i,:,j),line_styles{j},'LineWidth',1.5);
    end

    yline(0,'k:','HandleVisibility','off');
    title(var_titles{i});
    % xlabel('Months');
    xlim([0 nperiods-1]);
    xticks(0:12:nperiods-1);

    if i == 7
        ylabel(var_units{i},'Interpreter','latex');
    else
        ylabel(var_units{i});
    end

    if i == 5
        lgd = legend(calib_names,'Orientation','horizontal');
        lgd.Layout.Tile = 'north';
    end

    box on;
    grid on;
    hold off;
end

if saving
    exportgraphics(gcf,'figures/BP_2014_GIRFs_mechanism.pdf', ...
        'ContentType','vector');
end
