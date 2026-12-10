close all;

%% Initialize Dynare

dynare GI_2015

oo_.occbin.simul.piecewise = oo_.occbin.simul.piecewise(6:21,:);
oo_.occbin.simul.linear = oo_.occbin.simul.linear(6:21,:);

%% Plot IRFs

vars = {'r_an','mc','pie_an','yhat'};
titles = {'Interest Rate','Marginal Cost', ...
          'Inflation','Output'};
ylabels = {'Annualized %','% Deviation', ...
           'Annualized %','% Deviation'};

figure('Units','inches','Position',[1 1 6 1.6]);

tl = tiledlayout(1,4,'Padding','compact', ...
                     'TileSpacing','compact');

T = size(oo_.occbin.simul.piecewise,1);

for j = 1:length(vars)

    idx = strcmp(M_.endo_names,vars{j});

    % Extract simulation results
    irf_lin = oo_.occbin.simul.linear(:,idx);
    irf_occ = oo_.occbin.simul.piecewise(:,idx);

    % Convert marginal cost to percent deviations
    if strcmp(vars{j},'mc')
        mc_ss = oo_.steady_state(idx);
        irf_lin = 100*(irf_lin/mc_ss-1);
        irf_occ = 100*(irf_occ/mc_ss-1);
    end

    % Plot IRFs
    nexttile;
    plot(1:T,irf_lin,'--','LineWidth',1.5);
    hold on;
    plot(1:T,irf_occ,'-','LineWidth',1.5);
    yline(0,':k','HandleVisibility','off');

    title(titles{j});
    xlabel('Quarter');
    ylabel(ylabels{j});
    xlim([1 T]);
    box on;

end

% Shared legend centered above all panels
lgd = legend('Unconstrained','OccBin', ...
             'Orientation','horizontal');
lgd.Layout.Tile = 'north';


%% Save figure

exportgraphics(gcf,'figures/GI_2015_IRFs.pdf',...
               'ContentType','vector');