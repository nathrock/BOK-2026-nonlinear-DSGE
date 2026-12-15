clear; close all; clc;

%% Simulation settings

T = 10;
SHOCKSIZE = 3;

%% Positive productivity innovation

eval(sprintf(['dynare Mendoza_2010 -DSOLUTION=3 ' ...
    '-DSHOCKSIZE=%g -DHORIZON=%d noclearall'],SHOCKSIZE,T));

POS = oo_.occbin.simul.piecewise;
POS_LIN = oo_.occbin.simul.linear;
SS  = oo_.steady_state;

%% Negative productivity innovation

eval(sprintf(['dynare Mendoza_2010 -DSOLUTION=3 ' ...
    '-DSHOCKSIZE=%g -DHORIZON=%d noclearall'],-SHOCKSIZE,T));

NEG = oo_.occbin.simul.piecewise;
NEG_LIN = oo_.occbin.simul.linear;

%% Construct impulse responses

vars   = {'ya','cc','ii','tby'};
titles = {'GDP','Consumption','Investment','Trade Balance/GDP'};
units  = {'Percent','Percent','Percent','Percentage Points'};

IRF_POS = zeros(T,4);
IRF_NEG = zeros(T,4);

for j = 1:4

    idx = find(strcmp(M_.endo_names,vars{j}));

    if j < 4
        % Percentage deviations from steady state
        IRF_POS(:,j) = 100*(POS(:,idx)/SS(idx)-1);
        IRF_NEG(:,j) = -100*(NEG(:,idx)/SS(idx)-1);
    else
        % Percentage-point deviations from steady state
        IRF_POS(:,j) = 100*(POS(:,idx)-SS(idx));
        IRF_NEG(:,j) = -100*(NEG(:,idx)-SS(idx));
    end

end

%% Create figure

fig = figure('Units','inches', ...
    'Position',[1 1 6 1.6], ...
    'Color','w');

tl = tiledlayout(1,4, ...
    'TileSpacing','compact', ...
    'Padding','compact');

for j = 1:4

    nexttile;

    h1 = plot(1:T,IRF_POS(:,j),'b-', ...
        'LineWidth',1.5);
    hold on;

    h2 = plot(1:T,IRF_NEG(:,j),'r--', ...
        'LineWidth',1.5);

    yline(0,':k','HandleVisibility','off');

    title(titles{j},'FontWeight','normal');
    ylabel(units{j});
    xlabel('Years');

    xlim([1 T]);
    xticks([1 10 20 30 40]);

    set(gca,'FontSize',8,'Box','on');

end

lgd = legend([h1 h2], ...
    {'Positive Shock','Negative Shock (Sign Reversed)'}, ...
    'Orientation','horizontal', ...
    'FontSize',8, ...
    'Box','off');

lgd.Layout.Tile = 'south';

%% Export figure

if ~exist('figures','dir')
    mkdir('figures');
end

exportgraphics(fig, ...
    'figures/Mendoza_2010_Asymmetry.pdf', ...
    'ContentType','vector');



%%
idx_mu  = strcmp(M_.endo_names,'mu');
idx_brc = strcmp(M_.endo_names,'brc');
idx_sa  = strcmp(M_.endo_names,'sa');

fprintf('Slack periods (positive shock): %d\n', ...
    sum(POS(:,idx_brc)>1e-8));

fprintf('Slack periods (negative shock): %d\n', ...
    sum(NEG(:,idx_brc)>1e-8));

fprintf('Maximum productivity deviation: %.2e\n', ...
    max(abs([POS(:,idx_sa);NEG(:,idx_sa)])));

%% Construct impulse responses

T = size(POS,1);

vars   = {'ya','cc','ii','tby'};
titles = {'GDP','Consumption','Investment','Trade Balance/GDP'};
units  = {'Percent','Percent','Percent','Percentage Points'};

IRF_POS     = zeros(T,4);
IRF_NEG     = zeros(T,4);
IRF_POS_LIN = zeros(T,4);
IRF_NEG_LIN = zeros(T,4);

for j = 1:4

    idx = find(strcmp(M_.endo_names,vars{j}));

    if j < 4
        % Percentage deviations from steady state
        scale = 100/SS(idx);
    else
        % Percentage-point deviations from steady state
        scale = 100;
    end

    IRF_POS(:,j)     =  scale*(POS(:,idx)-SS(idx));
    IRF_NEG(:,j)     = -scale*(NEG(:,idx)-SS(idx));
    IRF_POS_LIN(:,j) =  scale*(POS_LIN(:,idx)-SS(idx));
    IRF_NEG_LIN(:,j) = -scale*(NEG_LIN(:,idx)-SS(idx));

end

%% Verify symmetry of the always-binding solution

fprintf('Maximum linear asymmetry: %.2e\n', ...
    max(abs(IRF_POS_LIN-IRF_NEG_LIN),[],'all'));

%% Create figure

fig = figure('Units','inches', ...
    'Position',[1 1 5.5 1.8], ...
    'Color','w');

tl = tiledlayout(1,4, ...
    'TileSpacing','compact', ...
    'Padding','compact');

ax = gobjects(4,1);

for j = 1:4

    ax(j) = nexttile;

    h1 = plot(1:T,IRF_POS(:,j),'b-', ...
        'LineWidth',1.5);
    hold on

    h2 = plot(1:T,IRF_NEG(:,j),'r--', ...
        'LineWidth',1.5);

    h3 = plot(1:T,IRF_POS_LIN(:,j),'k:', ...
        'LineWidth',1.5);

    yline(0,':','Color',[0.6 0.6 0.6], ...
        'HandleVisibility','off');

    title(titles{j},'FontWeight','normal');
    ylabel(units{j});
    xlabel('Years');

    xlim([1 T]);
    xticks([1 T]);

    set(gca,'FontSize',8,'Box','on');
    grid on

end

linkaxes(ax,'x');

lgd = legend([h1 h2 h3], ...
    {'Rate Increase','Rate Decrease (Sign Reversed)', ...
     'Always Binding'}, ...
    'Orientation','horizontal', ...
    'FontSize',7,'Box','off');

lgd.Layout.Tile = 'south';

%% Export figure

exportgraphics(fig, ...
    'figures/Mendoza_2010_AlwaysBinding.pdf', ...
    'ContentType','vector');