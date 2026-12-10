clear; close all; clc;

%% Initialize Dynare

dynare DRT_2018_disaster

%% GIRF settings

options_.irf        = 60;
options_.replic     = 10000;
options_.nograph    = true;
options_.noprint    = true;
options_.irf_shocks = {'evola'};

%% Model specifications

phip_grid = [1e-6,240];  % Flexible vs. sticky prices

varnames  = {'y','c','inv','mu'};
vartitles = {'Output','Consumption','Investment','Markup'};

girfs = zeros(length(varnames),options_.irf,length(phip_grid));

%% Solve model and compute GIRFs

for j = 1:length(phip_grid)

    % Set price adjustment cost parameter
    set_param_value('phip',phip_grid(j));

    % Common random numbers across calibrations
    set_dynare_seed(1234);

    % Solve model and compute GIRFs
    [info,oo_,options_,M_] = ...
        stoch_simul(M_,options_,oo_,varnames);

    if info(1) ~= 0
        error('Solution failed for phip = %g',phip_grid(j));
    end

    % Extract GIRFs and convert to percent deviations
    for v = 1:length(varnames)

        var_pos = find(strcmp(M_.endo_names,varnames{v}));
        irf_name = [varnames{v},'_evola'];

        girfs(v,:,j) = 100*oo_.irfs.(irf_name) ...
                       /oo_.steady_state(var_pos);

    end

end

%% Plot GIRFs

t = 0:options_.irf-1;

figure('Units','inches','Position',[1 1 6 1.6]);

tiledlayout(1,4,'TileSpacing','compact',...
                'Padding','compact');

for v = 1:length(varnames)

    nexttile;

    plot(t,girfs(v,:,1),'--',...
         t,girfs(v,:,2),'-',...
         'LineWidth',1.5);

    hold on;
    yline(0,':k','HandleVisibility','off');

    title(vartitles{v});
    xlabel('Quarters');
    ylabel('Percent deviation');
    xlim([0 options_.irf-1]);

    box on;
    grid on;

    if v == 1
        lgd = legend('Flexible Prices','Sticky Prices','Orientation','horizontal');
        lgd.Layout.Tile = 'north';
    end

end

%% Save figure

exportgraphics(gcf,'figures/DRT_2018_GIRFs.pdf',...
               'ContentType','vector');