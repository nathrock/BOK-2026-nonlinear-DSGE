% Sims (2017): Asymmetric effects of financial shocks

clear; close all; clc;

dynare Sims_2017.mod noclearall

%% IRF figure settings

T = 40;
vars = {'y','c','invest','mu'};
titles = {'Output','Consumption','Investment','Multiplier'};

colors = [0.0000 0.4470 0.7410;
          0.8500 0.3250 0.0980];

styles = {'--','-'};

% Construct impulse responses

IRF = zeros(T,length(vars),2);

for v = 1:length(vars)

    idx = find(strcmp(endo_names,vars{v}),1);

    for j = 1:2

        IRF(:,v,j) = results(j).piecewise(1:T,idx) ...
                     - steady_state(idx);

        if ~strcmp(vars{v},'mu')
            IRF(:,v,j) = 100*IRF(:,v,j)/steady_state(idx);
        end

    end
end

% Plot impulse responses

fig = figure('Color','w','Units','inches', ...
             'Position',[1 1 5.5 1.4]);

% Manual axes positioning
left   = [0.095 0.305 0.515 0.790];
bottom = 0.16;
width  = 0.16;
height = 0.6;

for v = 1:length(vars)

    ax = axes('Position',[left(v) bottom width height]);
    hold on;
    grid on;

    yline(0,':','Color',[0.65 0.65 0.65], ...
        'HandleVisibility','off');

    for j = 1:2
        h(j) = plot(1:T,IRF(:,v,j), ...
            'Color',colors(j,:), ...
            'LineStyle',styles{j}, ...
            'LineWidth',1.4);
    end

    title(titles{v},'Interpreter','latex','FontSize',9);

    xlim([1 T]);
    xticks([10 25 40]);
    xtickangle(0);

    if v == 1
        ylabel('\% deviation','Interpreter','latex');
    elseif v == 4
        ylabel('Level deviation','Interpreter','latex');
    end

    set(ax,'FontSize',8, ...
        'TickLabelInterpreter','latex', ...
        'TickDir','out', ...
        'Box','on', ...
        'Layer','top', ...
        'GridAlpha',0.15);

    ax.YAxis.Exponent = 0;

    % Automatically select vertical tick labels
    yticks('auto');

    % Threshold at which the constraint becomes slack
    if v == 4
        idx_mu = find(strcmp(endo_names,'mu'),1);
        yline(-steady_state(idx_mu),':k', ...
            'HandleVisibility','off');
    end

end

% Shared legend

lgd = legend(h, ...
    {'Positive shock ($+5\sigma_\xi$)', ...
     'Negative shock ($-5\sigma_\xi$)'}, ...
    'Interpreter','latex', ...
    'Orientation','horizontal', ...
    'FontSize',8, ...
    'Box','off');

lgd.ItemTokenSize = [18 8];
lgd.Units = 'normalized';

% Center legend horizontally
pos = lgd.Position;
pos(1) = (1-pos(3))/2;
pos(2) = .85;
lgd.Position = pos;

% Export figure

exportgraphics(fig,'figures/Sims_2017_Asymmetry.pdf', ...
    'ContentType','vector');

%% Impact Response Figure settings

vars = {'y','c','invest','n'};
titles = {'Output','Consumption','Investment','Hours'};

colors = [0.0000 0.4470 0.7410;
          0.8500 0.3250 0.0980];

styles = {'--','-'};

% Construct impact responses

Nshock = length(shock_grid);
IRF = zeros(Nshock,length(vars),2);

for v = 1:length(vars)

    idx = find(strcmp(endo_names,vars{v}),1);
    ss = steady_state(idx);

    % Always-binding solution
    IRF(:,v,1) = 100*(impact_linear(:,idx)/ss-1);

    % Occasionally binding solution
    IRF(:,v,2) = 100*(impact_occbin(:,idx)/ss-1);

end

% Plot impact responses

fig = figure('Color','w','Units','inches', ...
             'Position',[1 1 5.5 1.5]);

% Manual axes positioning
left   = [0.095 0.325 0.555 0.785];
bottom = 0.22;
width  = 0.16;
height = 0.57;

for v = 1:length(vars)

    ax = axes('Position',[left(v) bottom width height]);
    hold on;
    grid on;

    yline(0,':','Color',[0.5 0.5 0.5], ...
        'HandleVisibility','off');

    xline(0,':','Color',[0.5 0.5 0.5], ...
        'HandleVisibility','off');

    for j = 1:2
        h(j) = plot(shock_grid,IRF(:,v,j), ...
            'Color',colors(j,:), ...
            'LineStyle',styles{j}, ...
            'LineWidth',1.4);
    end

    title(titles{v},'Interpreter','latex','FontSize',9);

    xlim([-5 5]);
    xticks([-5 0 5]);
    xtickangle(0);

    if v == 1
        ylabel('\% deviation','Interpreter','latex');
    end

    set(ax,'FontSize',8, ...
        'TickLabelInterpreter','latex', ...
        'TickDir','out', ...
        'Box','on', ...
        'Layer','top', ...
        'GridAlpha',0.15);

    ax.YAxis.Exponent = 0;

end

% Shared horizontal axis label

annotation(fig,'textbox',[0 0.04 1 0.08], ...
    'String','Financial shock (standard deviations)', ...
    'Interpreter','latex', ...
    'HorizontalAlignment','center', ...
    'VerticalAlignment','middle', ...
    'FontSize',8, ...
    'EdgeColor','none', ...
    'Margin',0);

% Shared legend

lgd = legend(h, ...
    {'Always binding','Occasionally binding'}, ...
    'Interpreter','latex', ...
    'Orientation','horizontal', ...
    'FontSize',8, ...
    'Box','off');

lgd.ItemTokenSize = [18 8];
lgd.Units = 'normalized';

pos = lgd.Position;
pos(1) = (1-pos(3))/2;
pos(2) = 0.9;
lgd.Position = pos;

% Export figure
exportgraphics(fig,'figures/Sims_2017_Binding.pdf', ...
    'ContentType','vector');