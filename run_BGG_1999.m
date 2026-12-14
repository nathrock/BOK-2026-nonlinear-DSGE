clear; close all; clc;
savefigs = 1;
if savefigs && ~isfolder('figures'), mkdir('figures'); end

% Run Dynare
dynare BGG_1999_flexprice.mod noclearall

%% Evaluate policy functions

% Identify variables
N_pos = find(strcmp('N', M_.endo_names));
sigma_pos = find(strcmp('sigma', M_.endo_names));
C_pos = find(strcmp('C', M_.endo_names));
I_pos = find(strcmp('I', M_.endo_names));
Y_pos = find(strcmp('Y', M_.endo_names));
s_pos = find(strcmp('capital_spread', M_.endo_names));
F_pos = find(strcmp('default_annual', M_.endo_names));

% Deterministic steady state
yss = oo_.steady_state;
N_bar = yss(N_pos);
sigma_bar = yss(sigma_pos);

% Construct grids
ngrid = 201;
Ngrid = linspace(0.75*N_bar,1.25*N_bar,ngrid);
sigmagrid = linspace(0.75*sigma_bar,1.25*sigma_bar,ngrid);

% Allocate arrays for policy functions
pol1_N = zeros(M_.endo_nbr,ngrid);
pol2_N = zeros(M_.endo_nbr,ngrid);
pol1_sigma = zeros(M_.endo_nbr,ngrid);
pol2_sigma = zeros(M_.endo_nbr,ngrid);

% Zero current-period innovation
shock = zeros(1,M_.exo_nbr);

% Evaluate decision rules
for j = 1:ngrid

    % Vary lagged entrepreneurial net worth
    y0 = yss;
    y0(N_pos) = Ngrid(j);

    temp = simult_(M_,options1,y0,dr1,shock,1);
    pol1_N(:,j) = temp(:,end);

    temp = simult_(M_,options2,y0,dr2,shock,2);
    pol2_N(:,j) = temp(:,end);

    % Vary lagged idiosyncratic risk
    y0 = yss;
    y0(sigma_pos) = sigmagrid(j);

    temp = simult_(M_,options1,y0,dr1,shock,1);
    pol1_sigma(:,j) = temp(:,end);

    temp = simult_(M_,options2,y0,dr2,shock,2);
    pol2_sigma(:,j) = temp(:,end);

end

%% Plot policy functions: Net worth

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.8]);

tl = tiledlayout(1,4,'TileSpacing','tight','Padding','tight');

ax(1) = nexttile;
h = plot(Ngrid,pol1_N(C_pos,:),'--', ...
         Ngrid,pol2_N(C_pos,:),'-','LineWidth',1.25);
title('Consumption');

ax(2) = nexttile;
plot(Ngrid,pol1_N(I_pos,:),'--', ...
     Ngrid,pol2_N(I_pos,:),'-','LineWidth',1.25);
title('Investment');

ax(3) = nexttile;
plot(Ngrid,pol1_N(N_pos,:),'--', ...
     Ngrid,pol2_N(N_pos,:),'-', ...
     Ngrid,Ngrid,':k','LineWidth',1.25);
title('Net worth');

ax(4) = nexttile;
plot(Ngrid,400*pol1_N(s_pos,:),'--', ...
     Ngrid,400*pol2_N(s_pos,:),'-','LineWidth',1.25);
title('Spread (%)');

% Format axes
format_axes(ax);

set(ax,'FontName','Helvetica', ...
       'FontSize',7, ...
       'TitleFontSizeMultiplier',1.1, ...
       'TitleFontWeight','normal', ...
       'LineWidth',0.5, ...
       'TickLength',[0.015 0.015]);

% Common x-axis limits and ticks
linkaxes(ax,'x');
xlim(ax(1),[min(Ngrid),max(Ngrid)]);
set(ax,'XTick',[3 4]);

% Manually position tiled layout
tl.Units = 'normalized';
tl.OuterPosition = [0.01 0.14 0.98 0.75];

% Shared legend
lgd = legend(ax(1),h,{'First order','Second order'}, ...
    'Orientation','horizontal', ...
    'FontName','Helvetica', ...
    'FontSize',8, ...
    'Box','off');

lgd.ItemTokenSize = [15 8];
lgd.Units = 'normalized';
lgd.Position(1:2) = [.3, 1];

% Shared x-axis label
annotation(fig,'textbox',[0 0.005 1 0.10], ...
    'String','Lagged net worth', ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','middle', ...
    'FontName','Helvetica', ...
    'FontSize',8, ...
    'EdgeColor','none', ...
    'Margin',0);

% Export figure
if savefigs
    exportgraphics(fig,'figures/BGG_1999_pfs_N.pdf', ...
        'ContentType','vector');
end

%% Plot policy functions: Idiosyncratic risk

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.8]);

tl = tiledlayout(1,4,'TileSpacing','tight','Padding','tight');

ax(1) = nexttile;
h = plot(sigmagrid,pol1_sigma(Y_pos,:),'--', ...
         sigmagrid,pol2_sigma(Y_pos,:),'-','LineWidth',1.25);
title('Output');

ax(2) = nexttile;
plot(sigmagrid,pol1_sigma(I_pos,:),'--', ...
     sigmagrid,pol2_sigma(I_pos,:),'-','LineWidth',1.25);
title('Investment');

ax(3) = nexttile;
plot(sigmagrid,100*pol1_sigma(F_pos,:),'--', ...
     sigmagrid,100*pol2_sigma(F_pos,:),'-','LineWidth',1.25);
title('Default rate (%)');

ax(4) = nexttile;
plot(sigmagrid,400*pol1_sigma(s_pos,:),'--', ...
     sigmagrid,400*pol2_sigma(s_pos,:),'-','LineWidth',1.25);
title('Spread (%)');

% Format axes
format_axes(ax);

set(ax,'FontName','Helvetica', ...
       'FontSize',7, ...
       'TitleFontSizeMultiplier',1.0, ...
       'TitleFontWeight','normal', ...
       'LineWidth',0.5, ...
       'TickLength',[0.015 0.015]);

% Common x-axis limits and ticks
linkaxes(ax,'x');
xlim(ax(1),[min(sigmagrid),max(sigmagrid)]);
set(ax,'XTick',[0.22 0.26 0.30]);
xtickformat(ax(1),'%.2f');
xtickformat(ax(2),'%.2f');
xtickformat(ax(3),'%.2f');
xtickformat(ax(4),'%.2f');

% Manually position tiled layout
tl.Units = 'normalized';
tl.OuterPosition = [0.01 0.14 0.98 0.75];

% Shared legend
lgd = legend(ax(1),h,{'First order','Second order'}, ...
    'Orientation','horizontal', ...
    'FontName','Helvetica', ...
    'FontSize',8, ...
    'Box','off');

lgd.ItemTokenSize = [15 8];
lgd.Units = 'normalized';
lgd.Position(1:2) = [.3, 1];

% Shared x-axis label
annotation(fig,'textbox',[0 0.005 1 0.10], ...
    'String','Lagged idiosyncratic risk', ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','middle', ...
    'FontName','Helvetica', ...
    'FontSize',8, ...
    'EdgeColor','none', ...
    'Margin',0);

% Export figure
if savefigs
    exportgraphics(fig,'figures/BGG_1999_pfs_sigma.pdf', ...
        'ContentType','vector');
end

%% Evaluate interaction between net worth and risk

sigmalevels = sigma_bar*[0.9 1 1.1];
spread1 = zeros(numel(sigmalevels),ngrid);
spread2 = zeros(numel(sigmalevels),ngrid);

for k = 1:numel(sigmalevels)
    for j = 1:ngrid
        y0 = yss;
        y0(N_pos) = Ngrid(j);
        y0(sigma_pos) = sigmalevels(k);

        temp = simult_(M_,options1,y0,dr1,shock,1);
        spread1(k,j) = 400*temp(s_pos,end);

        temp = simult_(M_,options2,y0,dr2,shock,2);
        spread2(k,j) = 400*temp(s_pos,end);
    end
end

%% Plot policy functions: Interaction between net worth and risk

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.8]);

clear ax

ax(1) = axes(fig);
h = plot(Ngrid,spread1','LineWidth',1.25);
title('First order');

ax(2) = axes(fig);
plot(Ngrid,spread2','LineWidth',1.25);
title('Second order');

% Format axes
format_axes(ax);

set(ax,'FontName','Helvetica', ...
       'FontSize',7, ...
       'TitleFontSizeMultiplier',1.0, ...
       'TitleFontWeight','normal', ...
       'LineWidth',0.5, ...
       'TickLength',[0.015 0.015], ...
       'Units','normalized');

% Common axis limits and ticks
linkaxes(ax,'xy');
xlim(ax(1),[min(Ngrid),max(Ngrid)]);
set(ax,'XTick',[3 3.5 4]);
set(ax,'YTick',[-5 0 5 10 15]);

% Remove redundant y-axis tick labels
ax(2).YTickLabel = [];

% Shared y-axis label
ylabel(ax(1),'Capital spread (%)', ...
    'FontName','Helvetica','FontSize',8);

% Shared legend
lgd = legend(ax(1),h, ...
    {'Low risk','Steady-state risk','High risk'}, ...
    'Orientation','horizontal', ...
    'FontName','Helvetica', ...
    'FontSize',8, ...
    'Box','off');

lgd.ItemTokenSize = [15 8];
lgd.Units = 'normalized';

% Manually position axes and legend
ax(1).Position = [0.10 0.25 0.41 0.49];
ax(2).Position = [0.57 0.25 0.41 0.49];

lgd.Position(1:2) = [(1-lgd.Position(3))/2, 0.89];

% Shared x-axis label
annotation(fig,'textbox',[0.10 0.015 0.88 0.10], ...
    'String','Lagged net worth', ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','middle', ...
    'FontName','Helvetica', ...
    'FontSize',8, ...
    'EdgeColor','none', ...
    'Margin',0);

drawnow;

% Export figure
if savefigs
    exportgraphics(fig,'figures/BGG_1999_pfs_interaction.pdf', ...
        'ContentType','vector');
end

%% Compute GIRFs conditional on low entrepreneurial net worth

% Simulation settings
T = 41;
N_init = 3.0;

% Identify shocks
A_shock_pos = find(strcmp('eps_A',M_.exo_names));
sigma_shock_pos = find(strcmp('eps_sigma',M_.exo_names));

shock_pos = [A_shock_pos sigma_shock_pos];
shock_size = [-0.01 0.05];

% Initial conditions
y0 = yss;
y0(N_pos) = N_init;

% Allocate GIRF arrays
girf1 = zeros(M_.endo_nbr,T,2);
girf2 = zeros(M_.endo_nbr,T,2);

% Ensure pruning is used for the second-order simulations
options2.pruning = 1;

%% First-order GIRFs

% Future shocks can be set to zero because the first-order
% GIRFs are independent of future innovations.

shocks_base = zeros(T,M_.exo_nbr);

sim_base = simult_(M_,options1,y0,dr1,shocks_base,1);
sim_base = sim_base(:,end-T+1:end);

for j = 1:2

    shocks_alt = shocks_base;
    shocks_alt(1,shock_pos(j)) = shock_size(j);

    sim_alt = simult_(M_,options1,y0,dr1,shocks_alt,1);
    sim_alt = sim_alt(:,end-T+1:end);

    girf1(:,:,j) = sim_alt-sim_base;

end

%% Second-order GIRFs

% Under second-order pruning, common future zero-mean innovations
% cancel in expectation in the shocked-minus-baseline difference.
% Thus zero future innovations give the conditional mean response
% without Monte Carlo integration (in model units).

sim_base = simult_(M_,options2,y0,dr2,shocks_base,2);
sim_base = sim_base(:,end-T+1:end);

for j = 1:2
    shocks_alt = shocks_base;
    shocks_alt(1,shock_pos(j)) = shock_size(j);

    sim_alt = simult_(M_,options2,y0,dr2,shocks_alt,2);
    sim_alt = sim_alt(:,end-T+1:end);

    girf2(:,:,j) = sim_alt-sim_base;
end

%% State-dependent second-order GIRFs: Idiosyncratic risk

% Compare the same risk innovation at steady-state and low net worth.
% All other initial states remain at their deterministic steady states.
N_init_state = [N_bar N_init];
girf_N = zeros(M_.endo_nbr,T,2);

% Reuse the low-net-worth response computed above.
girf_N(:,:,2) = girf2(:,:,2);

% Compute the response at steady-state net worth.
y0_ss = yss;
y0_ss(N_pos) = N_init_state(1);
shocks_alt = shocks_base;
shocks_alt(1,sigma_shock_pos) = shock_size(2);

sim_base = simult_(M_,options2,y0_ss,dr2,shocks_base,2);
sim_alt = simult_(M_,options2,y0_ss,dr2,shocks_alt,2);
girf_N(:,:,1) = sim_alt(:,end-T+1:end)-sim_base(:,end-T+1:end);

%% Plot GIRFs

% Variables to plot
var_pos = [Y_pos I_pos N_pos s_pos];

var_titles = {'Output (%)', ...
              'Investment (%)', ...
              'Net worth (%)', ...
              'Spread (bps)'};

% Convert real variables to percentage deviations from steady
% state and the capital spread to annualized basis points
scale = [100/yss(Y_pos), ...
         100/yss(I_pos), ...
         100/yss(N_pos), ...
         40000];

fig_names = {'BGG_1999_GIRFs_A.pdf', ...
             'BGG_1999_GIRFs_sigma.pdf', ...
             'BGG_1999_GIRFs_state.pdf'};

% Use the same plotting loop for all three GIRF comparisons.
plot_first = cat(3,girf1,girf_N(:,:,1));
plot_second = cat(3,girf2,girf_N(:,:,2));
legend_labels = {{'First order','Second order'}, ...
                 {'First order','Second order'}, ...
                 {'Steady-state net worth','Low net worth'}};

time = 0:T-1;

% Manually position axes
left = 0.06;
width = 0.185;
gap = 0.06;
bottom = 0.25;
height = 0.49;

for j = 1:numel(fig_names)

    fig = figure('Color','w','Units','inches', ...
        'Position',[1 1 5.5 1.8]);

    clear ax

    for k = 1:4

        ax(k) = axes(fig);

        h = plot(time,scale(k)*plot_first(var_pos(k),:,j),'--', ...
                 time,scale(k)*plot_second(var_pos(k),:,j),'-', ...
                 'LineWidth',1.25);

        if k == 1
            hlegend = h;
        end

        yline(0,':k','LineWidth',0.5, ...
            'HandleVisibility','off');

        title(var_titles{k});

    end

    % Format axes
    format_axes(ax);

    set(ax,'FontName','Helvetica', ...
           'FontSize',7, ...
           'TitleFontSizeMultiplier',1.0, ...
           'TitleFontWeight','normal', ...
           'LineWidth',0.5, ...
           'TickLength',[0.015 0.015], ...
           'Units','normalized');

    % Common x-axis limits and ticks
    linkaxes(ax,'x');
    xlim(ax(1),[0 T-1]);
    set(ax,'XTick',[0 10 20 30 40], ...
           'XTickLabelRotation',0);

    % Shared legend
    lgd = legend(ax(1),hlegend, ...
        legend_labels{j}, ...
        'Orientation','horizontal', ...
        'FontName','Helvetica', ...
        'FontSize',8, ...
        'Box','off');

    lgd.ItemTokenSize = [15 8];
    lgd.Units = 'normalized';

    for k = 1:4
        ax(k).Position = ...
            [left+(k-1)*(width+gap),bottom,width,height];
    end

    % Center legend
    lgd.Position(1:2) = [(1-lgd.Position(3))/2,0.89];

    % Shared x-axis label
    annotation(fig,'textbox',[0 0.015 1 0.10], ...
        'String','Quarters after shock', ...
        'HorizontalAlignment','center', ...
        'VerticalAlignment','middle', ...
        'FontName','Helvetica', ...
        'FontSize',8, ...
        'EdgeColor','none', ...
        'Margin',0);

    drawnow;

    % Export figure
    if savefigs
        if ~isfolder('figures'), mkdir('figures'); end
        exportgraphics(fig,fullfile('figures',fig_names{j}), ...
            'ContentType','vector');
    end

end

%% Local formatting functions

function format_axes(ax)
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
end