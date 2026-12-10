close all;

%% Initialize Dynare

dynare BPRT_2024

% Bernstein et al. (2024): Figure 2 using Dynare decision rules
% Run after the third-order pruned stoch_simul in the DMP mod file.

%% GIRF simulation settings

settings.H = 60;                 % Monthly GIRF horizon
settings.h = 3;                  % Uncertainty forecast horizon
settings.R = 1000;                % Outer replications
settings.J = 64;                 % Inner replications
settings.shocksize = 2;           % Shock size in standard deviations
settings.burn = 1000;             % Ergodic simulation burn-in
settings.quarter_average = true;  % Average monthly responses
settings.seed = 12345;            % Random number seed
settings.progress_interval = 10; % Progress reporting frequency

%% Dynare simulation options

options3.order = 3;
options3.pruning = true;

%% Simulate GIRFs

[q,Guq,GUq] = BPRT_2024_GIRF(M_,options3,dr3,sim3,settings);

%% Reproduce Figure 2 from Bernstein et al. (2024) using Dynare decision rules.

figure('Units','inches','Position',[1 1 6 1.5], ...
    'Color','w');

tl = tiledlayout(1,4, ...
    'TileSpacing','compact', ...
    'Padding','compact');

for s = 1:2

    % Unemployment
    ax = nexttile;
    plot(q,Guq(:,s),'LineWidth',1.0);
    yline(0,':k','LineWidth',0.5);
    title('Unemployment','FontSize',8,'FontWeight','normal');
    ylabel('pp','FontSize',7);
    xlim([q(1),q(end)]);
    xticks(0:10:q(end));
    box on; grid on;

    ax.FontSize = 7;
    ax.LineWidth = 0.5;

    % Uncertainty
    ax = nexttile;
    plot(q,GUq(:,s),'LineWidth',1.0);
    yline(0,':k','LineWidth',0.5);
    title('Uncertainty','FontSize',8,'FontWeight','normal');
    ylabel('Level deviation','FontSize',7);
    xlim([q(1),q(end)]);
    xticks(0:10:q(end));
    box on; grid on;

    ax.FontSize = 7;
    ax.LineWidth = 0.5;

end

% Shared x-axis label
% xlabel(tl,'Quarters','FontSize',8);

% Leave room for group headings
tl.OuterPosition = [0 0 1 0.86];

% Group headings
annotation('textbox',[0.02 0.86 0.48 0.14], ...
    'String','Level Shock', ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','middle', ...
    'FontSize',9, ...
    'FontWeight','bold', ...
    'EdgeColor','none');

annotation('textbox',[0.52 0.86 0.48 0.14], ...
    'String','Volatility Shock', ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','middle', ...
    'FontSize',9, ...
    'FontWeight','bold', ...
    'EdgeColor','none');


exportgraphics(gcf,'figures/BPRT_2024_GIRFs.pdf', ...
    'ContentType','vector');