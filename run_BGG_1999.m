clear; close all; clc;
savefigs = 1;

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
tl = tiledlayout(1,4,'TileSpacing','compact','Padding','compact');

ax(1) = nexttile;
h = plot(Ngrid,pol1_N(C_pos,:),'--', ...
         Ngrid,pol2_N(C_pos,:),'-','LineWidth',1.5);
title('Consumption');

ax(2) = nexttile;
plot(Ngrid,pol1_N(I_pos,:),'--', ...
     Ngrid,pol2_N(I_pos,:),'-','LineWidth',1.5);
title('Investment');

ax(3) = nexttile;
plot(Ngrid,pol1_N(N_pos,:),'--', ...
     Ngrid,pol2_N(N_pos,:),'-', ...
     Ngrid,Ngrid,':k','LineWidth',1.5);
title('Current net worth');

ax(4) = nexttile;
plot(Ngrid,400*pol1_N(s_pos,:),'--', ...
     Ngrid,400*pol2_N(s_pos,:),'-','LineWidth',1.5);
title('Capital spread (%)');

format_axes(ax);
linkaxes(ax,'x');
xlim(ax(1),[min(Ngrid),max(Ngrid)]);
xlabel(tl,'Lagged net worth','FontSize',10);
common_legend(h,{'First order','Second order'});

if savefigs
    if ~isfolder('figures'), mkdir('figures'); end
    exportgraphics(fig,'figures/BGG_1999_pfs_N.pdf', ...
        'ContentType','vector');
end

%% Plot policy functions: Idiosyncratic risk

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.8]);
tl = tiledlayout(1,4,'TileSpacing','compact','Padding','compact');

ax(1) = nexttile;
h = plot(sigmagrid,pol1_sigma(Y_pos,:),'--', ...
         sigmagrid,pol2_sigma(Y_pos,:),'-','LineWidth',1.5);
title('Output');

ax(2) = nexttile;
plot(sigmagrid,pol1_sigma(I_pos,:),'--', ...
     sigmagrid,pol2_sigma(I_pos,:),'-','LineWidth',1.5);
title('Investment');

ax(3) = nexttile;
plot(sigmagrid,100*pol1_sigma(F_pos,:),'--', ...
     sigmagrid,100*pol2_sigma(F_pos,:),'-','LineWidth',1.5);
title('Default rate (%)');

ax(4) = nexttile;
plot(sigmagrid,400*pol1_sigma(s_pos,:),'--', ...
     sigmagrid,400*pol2_sigma(s_pos,:),'-','LineWidth',1.5);
title('Capital spread (%)');

format_axes(ax);
linkaxes(ax,'x');
xlim(ax(1),[min(sigmagrid),max(sigmagrid)]);
xlabel(tl,'Lagged idiosyncratic risk','FontSize',10);
common_legend(h,{'First order','Second order'});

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

%% Plot interaction between net worth and risk

fig = figure('Color','w','Units','inches', ...
    'Position',[1 1 5.5 1.8]);
tl = tiledlayout(1,2,'TileSpacing','compact','Padding','compact');

clear ax
ax(1) = nexttile;
h = plot(Ngrid,spread1','LineWidth',1.5);
title('First order');

ax(2) = nexttile;
plot(Ngrid,spread2','LineWidth',1.5);
title('Second order');

format_axes(ax);
linkaxes(ax,'xy');
xlim(ax(1),[min(Ngrid),max(Ngrid)]);
xlabel(tl,'Lagged net worth','FontSize',10);
ylabel(tl,'Capital spread (%)','FontSize',10);
common_legend(h,{'Low risk','Steady-state risk','High risk'});

if savefigs
    exportgraphics(fig,'figures/BGG_1999_pfs_interaction.pdf', ...
        'ContentType','vector');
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

function common_legend(h,labels)
lgd = legend(h,labels,'Orientation','horizontal', ...
    'FontSize',9,'Box','off');
lgd.ItemTokenSize = [20 10];
lgd.Layout.Tile = 'north';
end
