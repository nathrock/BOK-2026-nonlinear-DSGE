clear; close all; clc;

dynare SGU_2003.mod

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
pol3 = zeros(M_.endo_nbr, ngrid);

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

figure;

tiledlayout(2,2);

% Consumption
nexttile;
plot(dgrid, pol1(c_pos,:), '--', ...
     dgrid, pol2(c_pos,:), '-', ...
     'LineWidth', 1.5);
ylabel('Consumption');
xlabel('Lagged foreign debt');
grid on;

% Investment
nexttile;
plot(dgrid, pol1(i_pos,:), '--', ...
     dgrid, pol2(i_pos,:), '-', ...
     'LineWidth', 1.5);
ylabel('Investment');
xlabel('Lagged foreign debt');
grid on;

% Foreign debt
nexttile;
plot(dgrid, pol1(d_pos,:), '--', ...
     dgrid, pol2(d_pos,:), '-', ...
     dgrid, dgrid, ':k', ...
     'LineWidth', 1.5);
ylabel('Current foreign debt');
xlabel('Lagged foreign debt');
grid on;

% Domestic interest rate
nexttile;
plot(dgrid, 100*pol1(r_pos,:), '--', ...
     dgrid, 100*pol2(r_pos,:), '-', ...
     'LineWidth', 1.5);
ylabel('Domestic interest rate (%)');
xlabel('Lagged foreign debt');
grid on;

legend('First order', 'Second order', ...
    'Location', 'best');

% Figure dimensions
set(gcf,'Units','inches','Position',[1 1 6.5 3.5]);

% Save figure as pdf
exportgraphics(gcf,'figures/SGU_2003_pfs.pdf', ...
    'ContentType','vector');

%% Compute impulse response functions

% Simulation horizon
T = 40;

% Initial conditions: deterministic steady state
y0 = oo_.steady_state;% Set initial net foreign debt to zero
d0 = 0;
y0(d_pos) = d0;

% Set initial domestic interest rate consistent with debt
y0(r_pos) = r_bar + psi_2*(exp(d0-d_bar)-1);

% Construct innovation sequences
shock0 = zeros(T,M_.exo_nbr);
shock1 = shock0;

% One-standard-deviation positive productivity shock
shock1(1,1) = sqrt(M_.Sigma_e(1,1));

% First-order approximation
base1 = simult_(M_,options1,y0,dr1,shock0,1);
sim1  = simult_(M_,options1,y0,dr1,shock1,1);

% Second-order approximation
base2 = simult_(M_,options2,y0,dr2,shock0,2);
sim2  = simult_(M_,options2,y0,dr2,shock1,2);

% Compute deviations from baseline paths
% Retain only simulated periods (exclude initial conditions)
irf1 = sim1(:,end-T+1:end)-base1(:,end-T+1:end);
irf2 = sim2(:,end-T+1:end)-base2(:,end-T+1:end);

% Time vector
t = 0:T-1;

%% Plot impulse response functions

figure('Color','w');

tiledlayout(2,2);

% Consumption (% deviation)
nexttile;
plot(t,100*irf1(c_pos,:)/y0(c_pos),'--', ...
     t,100*irf2(c_pos,:)/y0(c_pos),'-', ...
     'LineWidth',1.5);
title('Consumption');
ylabel('Percent deviation');
xlabel('Period');
yline(0,':k');
grid on;
box on;

% Investment (% deviation)
nexttile;
plot(t,100*irf1(i_pos,:)/y0(i_pos),'--', ...
     t,100*irf2(i_pos,:)/y0(i_pos),'-', ...
     'LineWidth',1.5);
title('Investment');
ylabel('Percent deviation');
xlabel('Period');
yline(0,':k');
grid on;
box on;

% Debt (% deviation from steady state)
nexttile;
plot(t,100*irf1(d_pos,:)/d_bar,'--', ...
     t,100*irf2(d_pos,:)/d_bar,'-', ...
     'LineWidth',1.5);
title('Debt');
ylabel('Percent deviation');
xlabel('Period');
yline(0,':k');
grid on;
box on;

% Domestic interest rate (percentage point deviation)
nexttile;
plot(t,100*irf1(r_pos,:),'--', ...
     t,100*irf2(r_pos,:),'-', ...
     'LineWidth',1.5);
title('Domestic Interest Rate');
ylabel('Percentage point deviation');
xlabel('Period');
yline(0,':k');
grid on;
box on;

% Common legend
lgd = legend('First order','Second order', ...
    'Orientation','horizontal');
lgd.Layout.Tile = 'south';
ylabel('Percentage point deviation');
xlabel('Period');
yline(0,':k');
grid on;
box on;

% Common legend
lgd = legend('First order','Second order', ...
    'Orientation','horizontal');
lgd.Layout.Tile = 'south';

% Figure dimensions
set(gcf,'Units','inches','Position',[1 1 6.5 3.5]);

% Save figure as pdf
exportgraphics(gcf,'figures/SGU_2003_irfs.pdf', ...
    'ContentType','vector');