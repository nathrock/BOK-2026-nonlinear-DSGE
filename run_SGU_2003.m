clear; close all; clc;
savefigs = 1;

% Select calibration: 'Canada' or 'Korea'
calibration = 'Korea';

% Run Dynare with selected calibration
eval(['dynare SGU_2003.mod -DCALIBRATION="' calibration '" noclearall']);

%% Evaluate policy functions

% Identify variables
d_pos = find(strcmp('d', M_.endo_names));
r_pos = find(strcmp('r', M_.endo_names));
c_pos = find(strcmp('c', M_.endo_names));
i_pos = find(strcmp('i', M_.endo_names));

% Construct grid for lagged foreign debt
ngrid = 201;
dgrid = linspace(d_bar-1, d_bar+1, ngrid);

% Allocate arrays for policy functions
pol1 = zeros(M_.endo_nbr, ngrid);
pol2 = zeros(M_.endo_nbr, ngrid);

% Zero current-period innovation
shock = zeros(1, M_.exo_nbr);

% Evaluate decision rules
for j = 1:ngrid

    % Initialize variables at deterministic steady state
    y0 = oo_.steady_state;

    % Vary lagged foreign debt
    y0(d_pos) = dgrid(j);

    % Set lagged interest rate consistently
    y0(r_pos) = r_bar ...
        + psi_2*(exp(dgrid(j)-d_bar)-1);

    % Evaluate first-order decision rule
    temp = simult_(M_, options1, y0, dr1, shock, 1);
    pol1(:,j) = temp(:,end);


    % Evaluate second-order decision rule
    temp = simult_(M_, options2, y0, dr2, shock, 2);
    pol2(:,j) = temp(:,end);

end

%% Plot policy functions

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.8]);

tl = tiledlayout(1,4, ...
    'TileSpacing','compact', ...
    'Padding','compact');

% Consumption
ax(1) = nexttile;
h = plot(dgrid, pol1(c_pos,:), '--', ...
         dgrid, pol2(c_pos,:), '-', ...
         'LineWidth',1.5);
title('Consumption');

% Investment
ax(2) = nexttile;
plot(dgrid, pol1(i_pos,:), '--', ...
     dgrid, pol2(i_pos,:), '-', ...
     'LineWidth',1.5);
title('Investment');

% Foreign debt
ax(3) = nexttile;
plot(dgrid, pol1(d_pos,:), '--', ...
     dgrid, pol2(d_pos,:), '-', ...
     dgrid, dgrid, ':k', ...
     'LineWidth',1.5);
title('Current debt');

% Domestic interest rate
ax(4) = nexttile;
plot(dgrid, 100*pol1(r_pos,:), '--', ...
     dgrid, 100*pol2(r_pos,:), '-', ...
     'LineWidth',1.5);
title('Domestic rate (%)');

% Common axes formatting
set(ax,'FontSize',9, ...
       'FontName','Helvetica', ...
       'TitleFontSizeMultiplier',1.1, ...
       'TitleFontWeight','normal', ...
       'LineWidth',0.75, ...
       'TickDir','out', ...
       'TickLength',[0.015 0.015], ...
       'GridAlpha',0.15, ...
       'XGrid','on', ...
       'YGrid','on', ...
       'Box','on');

% Common horizontal axis limits and ticks
linkaxes(ax,'x');
xlim(ax(1),[min(dgrid),max(dgrid)]);
set(ax,'XTick',-2:1:0);

% Shared horizontal axis label
xlabel(tl,'Lagged debt','FontSize',10);

% Common legend
lgd = legend(h,{'First order','Second order'}, ...
    'Orientation','horizontal', ...
    'FontSize',9, ...
    'Box','off');

lgd.ItemTokenSize = [20 10];
lgd.Layout.Tile = 'north';

% Save figure as PDF
if savefigs
    exportgraphics(fig, ...
        ['figures/SGU_2003_pfs_',calibration,'.pdf'], ...
        'ContentType','vector');
end

%% Compute impulse response functions

% Simulation horizon
T = 11;

% Deterministic steady state
y0 = oo_.steady_state;

% Initial conditions
y_init = y0;

% Initial net foreign debt-to-annualized-GDP ratio
debt_init = -0.3752;  % Korea, 2026Q1

% Convert initial debt to model units
d0 = yss*debt_init;
y_init(d_pos) = d0;

% Set initial domestic interest rate consistent with debt
if abs(eta) < 1e-8
    y_init(r_pos) = r_bar + psi_2*(d0-d_bar);
else
    y_init(r_pos) = r_bar + ...
        (psi_2/eta)*expm1(eta*(d0-d_bar));
end

% Construct innovation sequences
shock0 = zeros(T,M_.exo_nbr);
shock1 = shock0;

% One-standard-deviation positive productivity shock
shock1(1,1) = sqrt(M_.Sigma_e(1,1));

% First-order approximation
base1 = simult_(M_,options1,y_init,dr1,shock0,1);
sim1  = simult_(M_,options1,y_init,dr1,shock1,1);

% Second-order approximation
base2 = simult_(M_,options2,y_init,dr2,shock0,2);
sim2  = simult_(M_,options2,y_init,dr2,shock1,2);

% Compute deviations from baseline paths
% Retain only simulated periods (exclude initial conditions)
irf1 = sim1(:,end-T+1:end)-base1(:,end-T+1:end);
irf2 = sim2(:,end-T+1:end)-base2(:,end-T+1:end);

% Time vector
t = 0:T-1;

%% Plot impulse response functions

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.6]);

tl = tiledlayout(1,4, ...
    'TileSpacing','compact', ...
    'Padding','compact');

% Consumption (% deviation)
ax(1) = nexttile;
h = plot(t,100*irf1(c_pos,:)/y0(c_pos),'--', ...
         t,100*irf2(c_pos,:)/y0(c_pos),'-', ...
         'LineWidth',1.5);
title('Consumption (%)');

% Investment (% deviation)
ax(2) = nexttile;
plot(t,100*irf1(i_pos,:)/y0(i_pos),'--', ...
     t,100*irf2(i_pos,:)/y0(i_pos),'-', ...
     'LineWidth',1.5);
title('Investment (%)');

% Net foreign debt (% of steady-state annualized GDP)
ax(3) = nexttile;
plot(t,100*irf1(d_pos,:)/(4*yss),'--', ...
     t,100*irf2(d_pos,:)/(4*yss),'-', ...
     'LineWidth',1.5);
title('Debt (% of GDP)');

% Domestic interest rate (pp deviation)
ax(4) = nexttile;
plot(t,100*irf1(r_pos,:),'--', ...
     t,100*irf2(r_pos,:),'-', ...
     'LineWidth',1.5);
title('Domestic rate (pp)');

% Common axes formatting
set(ax,'FontSize',9, ...
       'FontName','Helvetica', ...
       'TitleFontSizeMultiplier',1.1, ...
       'TitleFontWeight','normal', ...
       'LineWidth',0.75, ...
       'TickDir','out', ...
       'TickLength',[0.015 0.015], ...
       'GridAlpha',0.15, ...
       'XGrid','on', ...
       'YGrid','on', ...
       'Box','on');

% Zero reference lines
for j = 1:numel(ax)
    yline(ax(j),0,':k', ...
        'LineWidth',0.75, ...
        'HandleVisibility','off');
end

% Common horizontal axis limits
linkaxes(ax,'x');
xlim(ax(1),[min(t),max(t)]);

% Common legend
lgd = legend(h,{'First order','Second order'}, ...
    'Orientation','horizontal', ...
    'FontSize',9, ...
    'Box','off');

lgd.ItemTokenSize = [20 10];
lgd.Layout.Tile = 'north';

% Save figure as PDF
if savefigs
    exportgraphics(fig, ...
        ['figures/SGU_2003_irfs_',calibration,'.pdf'], ...
        'ContentType','vector');
end