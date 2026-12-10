function Born_Pfeifer_2014_results(M_, oo_, options_, country_string, replications, estimation, estimation_replications, end_save_string, output_dir)
% Standalone postprocessing for Born and Pfeifer (2014).
% Run Dynare on the model-only .mod first, then call this function.
% Requires original replication helpers simult_FGRU, generate_FGRU_shocks,
% get_quarterly_moments, and (optional) smm_diff_function and csminwel.
% The original FGRU pruning and aggregation conventions are preserved.
% Example: Born_Pfeifer_2014_results(M_,oo_,options_,'Argentina');
arguments
    M_ (1,1) struct
    oo_ (1,1) struct
    options_ (1,1) struct
    country_string (1,:) char {mustBeMember(country_string,{'Argentina','Ecuador','Venezuela','Brazil'})}
    replications (1,1) double {mustBeInteger,mustBePositive} = 10000
    estimation (1,1) logical = false
    estimation_replications (1,1) double {mustBeInteger,mustBePositive} = 200
    end_save_string (1,:) char = ''
    output_dir (1,:) char = 'results'
end
assert(options_.order == 3,'Expected a third-order solution.');
assert(isfield(oo_,'dr') && isfield(oo_.dr,'ys'),'Solve the model first.');
endo_names = cellstr(M_.endo_names);
exo_names = cellstr(M_.exo_names);
if ~isfolder(output_dir), mkdir(output_dir); end
% Legacy helpers may expect padded character arrays and global model data.
% Their source was not supplied; inspect/update them separately if needed.
for helper = {'simult_FGRU','generate_FGRU_shocks','get_quarterly_moments'}
    assert(~isempty(which(helper{1})), 'Missing replication helper: %s',helper{1});
end
if estimation
    assert(~isempty(which('smm_diff_function')) && ~isempty(which('csminwel')), ...
        'Missing SMM replication helpers.');
end

npts=96;

%******************************get ergodic mean in the absence of shocks as baseline**************************************
%******************************Note: we don't do an additional convergence check here*************************************
%******************************Other parametrizations might require it+++++++++++++++*************************************

burnin=4000; %periods for convergence
shocks_mat_with_zeros=zeros(burnin,M_.exo_nbr); %shocks set to 0 to simulate without uncertainty
%% Note that simult_FGRU.m uses the original non-standard pruning scheme
out_noshock = simult_FGRU(oo_.dr.ys,oo_.dr,shocks_mat_with_zeros,options_.order,zeros(size(oo_.dr.ys)),zeros(M_.exo_nbr,1)); %simulate series
%% To simulate series with proper pruning scheme as in Andreasen et al. (2013), use the following code
%out_noshock = simult_(M_,options_,oo_.dr.ys,oo_.dr,shocks_mat_with_zeros,options_.order); %simulate series

log_deviations_SS_noshock=out_noshock-oo_.dr.ys; %subtract steady state to get deviations from steady state
ergodicmean_no_shocks=out_noshock(:,end); %EMAS is the final point
nx_y_EMAS=ergodicmean_no_shocks(find(strcmp('NX_Y', endo_names)),1); %Extract net export share


%******************************simulate data from monthly model**************************************
out_withshock=NaN(M_.endo_nbr,npts,replications);%initialize matrix

%use FGRU shocks
winsorizing_dummy=1; %enable winsorizing
[shock_mat]=generate_FGRU_shocks(replications,winsorizing_dummy);

fprintf('\n');
for ii=1:replications
    %use FV et al. pruning and start at EMAS
    if ii==1
        [y_, y1st]= simult_FGRU(ergodicmean_no_shocks,oo_.dr,shock_mat(1:end-1,:,ii),options_.order,zeros(size(oo_.dr.ys)),zeros(M_.exo_nbr,1)); %last shock is only needed as initial condition for next run, see the description in the technical appendix of Born/Pfeifer
    else
        u_1_start=shock_mat(end,:,ii-1); %stale first order shock term from previous run used in FGRU
        [y_, y1st]= simult_FGRU(ergodicmean_no_shocks,oo_.dr,shock_mat(1:end-1,:,ii),options_.order,y1st(:,end),u_1_start');        
    end
    out_withshock(:,:,ii) =y_; %use all simulated time points including the leading steady state
    if mod(ii,50)==0
        fprintf('%d out of %d replications done.\n',ii,replications);
    end    
end

%Define FGRU numbers for comparison
if strcmpi(country_string, 'Argentina') 
    moments_emp(1,1)=4.77; %sigma_Y
    moments_emp(2,1)=1.31; %sigma_C/sigma_Y
    moments_emp(3,1)=3.81; %sigma_I/sigma_Y
    moments_emp(4,1)=39.33/100; %std(NX); additional 100 to counteract FV et al.'s division by 100 
    moments_emp(5,1)=-0.76; %corr(NX,Y)
    moments_emp(6,1)=moments_emp(4,1);
    moments_emp(7,1)=moments_emp(5,1);
    moments_emp(8,1)=1.78; %NX_Y at EMAS

    %Compute empirical moments
    %Data taken from FGRU empirical_moments.m
    %Sample in Argentina: 1993.Q1 - 2004.Q3, Data already seasonally adjusted

    argentina = [2016.467561	2095.869247	2137.676896	2166.951094	2175.798117	2242.036534	2239.864023	2285.238574	2246.511413	2151.566347	2136.151074	2145.778626	2232.466727	2287.22935	2337.615837	2383.442625	2441.261108	2477.999896	2550.86982	2570.334379	2591.23162	2630.790938	2607.875573	2545.079724	2500.885579	2457.383581	2440.436286	2487.918125	2499.957636	2435.335604	2424.920743	2442.370239	2445.075581	2413.789978	2301.054384	2169.392728	2043.696194	2142.344359	2131.246469	2168.339259	2216.773348	2319.914265	2360.289715	2428.737136	2483.616853	2496.180543	2560.028872
    1605.963844	1685.023459	1713.336044	1729.684839	1768.561576	1817.17525	1809.925398	1808.079891	1772.14507	1708.586507	1684.499721	1700.580324	1757.596683	1767.47444	1837.056912	1874.933674	1913.167457	1942.197719	2021.976158	2037.753747	2011.134508	2073.05066	2069.126142	2034.342373	2009.718836	2017.867655	1992.804511	2015.777775	2007.448208	1970.949082	1952.963029	1951.051781	1983.315394	1949.333817	1825.147839	1735.471017	1598.021139	1489.154227	1466.980897	1477.756631	1527.103842	1670.035294	1716.200903	1740.409184	1747.271476	1795.925268	1823.679464
    440.401957	470.1074034	498.9707866	506.4000496	500.3671204	512.1548825	510.90428	536.5915389	510.0848211	426.5299916	460.499141	462.3868639	490.7800217	525.7711258	529.1684184	531.3441593	564.4102345	596.0305228	605.1044022	615.5751767	652.28283	638.1696163	617.2442759	576.7648241	533.2269932	494.9932933	503.8938121	512.8872207	517.1609677	500.2337674	484.6050151	485.5896064	482.025197	472.3574426	413.7977432	327.912866	186.8928758	307.9665196	248.4189732	294.745173	320.2710351	374.5377063	382.5689289	455.8055897	508.3327661	508.7994571	545.9706644
    -25.53093131	-66.2630349	-68.60715319	-73.09687997	-88.05088558	-93.56859263	-75.11680056	-61.2627784	-33.8868488	8.666970808	-3.069221696	-14.06030091	-15.87221991	-17.3729521	-20.79617005	-16.81735279	-42.37149796	-67.6592032	-70.371787	-75.88774685	-82.21457327	-79.15282628	-76.33406291	-63.6779483	-50.27843905	-46.52274761	-59.62486371	-42.71847035	-27.96263341	-24.61147658	-21.62606656	2.287599415	-15.54782754	-0.025148149	54.26939716	103.9272826	247.9283239	359.1558529	412.1323747	397.6816383	354.1510176	291.8875888	259.1683081	230.8455176	210.5368151	214.8534078	186.8694046
    2020.834869	2088.867827	2143.699678	2162.988008	2180.877811	2235.76154	2245.712878	2283.408651	2248.343042	2143.783469	2141.92964	2148.906887	2232.504485	2275.872614	2345.42916	2389.460481	2435.206193	2470.569039	2556.708774	2577.441177	2581.202765	2632.06745	2610.036355	2547.429249	2492.66739	2466.3382	2437.073459	2485.946525	2496.646542	2446.571373	2415.941978	2438.928987	2449.792763	2421.666111	2293.214979	2167.311166	2032.842339	2156.276599	2127.532245	2170.183443	2201.525895	2336.46059	2357.93814	2427.060292	2466.141057	2519.578133	2556.519533] ;

    %extract cyclical properties
    [yt,yd] = local_hpfilter(log(argentina(1,:)'),1600) ;
    [nx_y_t,nx_y_d] = local_hpfilter((argentina(4,:)./(argentina(1,:)))',1600) ;
    moments_emp(9,1)=std(nx_y_d)*100;
    moments_emp(10,1)=corr(nx_y_d,yd);

    FGRU_moments(1,1)=5.30;
    FGRU_moments(2,1)=1.54;
    FGRU_moments(3,1)=3.90;
    FGRU_moments(4,1)=NaN;
    FGRU_moments(5,1)=NaN;
    FGRU_moments(6,1)=0.48;
    FGRU_moments(7,1)=0.05;
    FGRU_moments(8,1)=1.75;
    FGRU_moments(9:10,1)=NaN;
end

if strcmpi(country_string, 'Ecuador') 
    moments_emp(1,1)=2.46;
    moments_emp(2,1)=2.48;
    moments_emp(3,1)=9.32;
    moments_emp(4,1)=65/100; %additional 100 to counteract FV et al.'s division by 100 
    moments_emp(5,1)=-0.60;
    moments_emp(6,1)=moments_emp(4,1);
    moments_emp(7,1)=moments_emp(5,1);
    moments_emp(8,1)=3.86;
    moments_emp(9:10,1)=NaN;

    FGRU_moments(1,1)=2.23;
    FGRU_moments(2,1)=2.13;
    FGRU_moments(3,1)=9.05;
    FGRU_moments(4,1)=NaN;
    FGRU_moments(5,1)=NaN;
    FGRU_moments(6,1)=1.77;
    FGRU_moments(7,1)=-0.04;
    FGRU_moments(8,1)=3.95;
    FGRU_moments(9:10,1)=NaN;
end


if strcmpi(country_string, 'Venezuela') 
    moments_emp(1,1)=4.72;
    moments_emp(2,1)=0.87;
    moments_emp(3,1)=3.42;
    moments_emp(4,1)=18/100; %additional 100 to counteract FV et al.'s division by 100 
    moments_emp(5,1)=-0.11;
    moments_emp(6,1)=moments_emp(4,1);
    moments_emp(7,1)=moments_emp(5,1);
    moments_emp(8,1)=4.07;
    moments_emp(9:10,1)=NaN;

    FGRU_moments(1,1)=4.56;
    FGRU_moments(2,1)=0.51;
    FGRU_moments(3,1)=3.81;
    FGRU_moments(4,1)=NaN;
    FGRU_moments(5,1)=NaN;
    FGRU_moments(6,1)=1.60;
    FGRU_moments(7,1)=-0.10;
    FGRU_moments(8,1)=4.14;
    FGRU_moments(9:10,1)=NaN;
end


if strcmpi(country_string, 'Brazil') 
    moments_emp(1,1)=4.64;
    moments_emp(2,1)=1.10;
    moments_emp(3,1)=1.65;
    moments_emp(4,1)=23/100; %additional 100 to counteract FV et al.'s division by 100 
    moments_emp(5,1)=-0.26;
    moments_emp(6,1)=moments_emp(4,1);
    moments_emp(7,1)=moments_emp(5,1);
    moments_emp(8,1)=0.1;
    moments_emp(9:10,1)=NaN;

    FGRU_moments(1,1)=4.52;
    FGRU_moments(2,1)=0.44;
    FGRU_moments(3,1)=1.67;
    FGRU_moments(4,1)=NaN;
    FGRU_moments(5,1)=NaN;
    FGRU_moments(6,1)=0.60;
    FGRU_moments(7,1)=0.18;
    FGRU_moments(8,1)=0.52;
    FGRU_moments(9:10,1)=NaN;
end



%******************************Aggregate data and evaluate moments**************************************
%compute moments on model data
[moments_short]=get_quarterly_moments(out_withshock(:,:,1:min(200,replications)),ergodicmean_no_shocks,M_,oo_);
% moments_short(9,:)=[nx_y_share nx_y_share];
[moments_long, row_names, column_names, std_nx]=get_quarterly_moments(out_withshock,ergodicmean_no_shocks,M_,oo_);
% moments_long(9,:)=[nx_y_share nx_y_share];
stdevs=cumsum(std_nx)./(1:replications)';

%original calibration
fprintf('%25s\n',['Moments Original ',end_save_string])

fprintf('%25s \t %10s \t %10s \t %10s \t %10s \t %10s \t %10s \n','','Data','FGRU',sprintf('Sum(%d)',min(200,replications)),sprintf('Sum(%d)',replications),sprintf('Mean(%d)',min(200,replications)),sprintf('Mean(%d)',replications))
for ii=1:size(row_names,1)
fprintf('%25s \t %10.2f \t %10.2f \t %10.2f \t %10.2f \t %10.2f \t %10.2f\n',row_names{ii,1},moments_emp(ii,1),FGRU_moments(ii,1),moments_short(ii,1),moments_long(ii,1),moments_short(ii,2),moments_long(ii,2))
end

%******************************Generate and display IRFs**************************************

shock_mat=zeros(npts,M_.exo_nbr); %initialize shock matrix
shock_mat(1,find(strcmp('u_sigma_r', exo_names)))=1; %set risk shock to 1 standard deviation
shock_string=exo_names{strcmp('u_sigma_r', exo_names)}; %extract name
out_withshock=simult_FGRU(ergodicmean_no_shocks,oo_.dr,shock_mat,options_.order,zeros(size(oo_.dr.ys)),shock_mat(1,:)'); %simulate series after shock
%% To simulate serires with proper pruning scheme as in Andreasen et al. (2013), use the following code
% out_withshock = simult_(ergodicmean_no_shocks,oo_.dr,shock_mat,options_.order); %simulate series
IRFS = (out_withshock - ergodicmean_no_shocks)*100; %express as percentage deviations from EMAS; entries that need to be treated differently are subsequently overwritten

% express interest rates as annualized basis points (12 months times 100 to be in percentage points time 100 for basis points)
IRFS(find(strcmp('eps_r', endo_names)),:)=12*100*100*(out_withshock(find(strcmp('eps_r', endo_names)),:)-ergodicmean_no_shocks(find(strcmp('eps_r', endo_names)))); %yearly interest rate in basis points
IRFS(find(strcmp('eps_tb', endo_names)),:)=12*100*100*(out_withshock(find(strcmp('eps_tb', endo_names)),:)-ergodicmean_no_shocks(find(strcmp('eps_tb', endo_names)))); %yearly interest rate in basis points
IRFS(find(strcmp('r', endo_names)),:)=12*100*100*(out_withshock(find(strcmp('r', endo_names)),:)-ergodicmean_no_shocks(find(strcmp('r', endo_names)))); %yearly interest rate in basis points

%express debt in percentage deviations from ergodic mean in absence of shocks
IRFS(find(strcmp('D', endo_names)),:)=IRFS(find(strcmp('D', endo_names)),:)/(ergodicmean_no_shocks(find(strcmp('D', endo_names)))); %deviation from debt; debt was not logged, so the difference from the EMAS needs to be normalized by EMAS


plot_vars={'C';'I';'Y';'H';'eps_r';'D'};
plot_vars_heading={'Consumption';'Investment';'Output';'Hours';'Interest Rate Spread';'Debt'};


%aggregate to quarterly IRFs
n_quarters=floor(npts/3);
for ii=1:n_quarters
    IRFS_quarterly(:,ii)=mean(IRFS(:,1+(ii-1)*3+1:1+ii*3),2); %Correct aggregation by mean; start aggregation at point 2 to get rid of initial condition
    IRFS_quarterly_FGRU(:,ii)=sum(IRFS(:,1+(ii-1)*3+1:1+ii*3),2); %FGRU aggregation by sum; start aggregation at point 2 to get rid of initial condition
end

%take care of properly aggregated variables in FGRU by dividing them by three
IRFS_quarterly_FGRU(find(strcmp('r', endo_names)),:)=IRFS_quarterly_FGRU(find(strcmp('r', endo_names)),:)/3;
IRFS_quarterly_FGRU(find(strcmp('eps_r', endo_names)),:)=IRFS_quarterly_FGRU(find(strcmp('eps_r', endo_names)),:)/3;
IRFS_quarterly_FGRU(find(strcmp('eps_tb', endo_names)),:)=IRFS_quarterly_FGRU(find(strcmp('eps_tb', endo_names)),:)/3;
IRFS_quarterly_FGRU(find(strcmp('D', endo_names)),:)=IRFS_quarterly_FGRU(find(strcmp('D', endo_names)),:)/3;


figure('name','Comparison FGRU IRFS')
for ii=1:6
    subplot(3,2,ii)
    IRF_plot=IRFS_quarterly(find(strcmp(plot_vars(ii,:), endo_names)),:);
    IRF_plot_FGRU=IRFS_quarterly_FGRU(find(strcmp(plot_vars(ii,:), endo_names)),:);
    if max(abs(IRF_plot)) >1e-10
        plot(1:n_quarters,IRF_plot,'b-',1:n_quarters,IRF_plot_FGRU,'r--','LineWidth',1.5)
    else
        plot(1:n_quarters,zeros(1,n_quarters),'b-',1:n_quarters,zeros(1,n_quarters),'r--','LineWidth',1.5) 
    end
    if ii==5
    legend('Correct Aggregation','FGRU Aggregation')
    end
    title(plot_vars_heading(ii,:))
    axis tight
    grid on
    hold on
    plot((1:n_quarters),zeros(1,n_quarters),'r')
end
exportgraphics(gcf, fullfile(output_dir, ['IRF_comparison_',country_string,end_save_string,'.eps']), 'ContentType','vector');


%******************************Generate Figure 6**************************************

% Preserve original Figure 6 timing (includes initial condition, unlike comparison figure).
%Compute IRFS, accounting for variables in percent instead of percentage points and the fact that the EMAS is 0 for CA and NX
for ii=1:n_quarters
    IRFS = (out_withshock - ergodicmean_no_shocks)*100;
    D_IRF_quarterly(:,ii)=mean(out_withshock(find(strcmp('D', endo_names)),(ii-1)*3+1:ii*3));
    Y_IRF_quarterly(:,ii)=sum(exp(out_withshock(find(strcmp('Y', endo_names)),(ii-1)*3+1:ii*3))); %get quarterly output as sum of exp() of logged monthly values
    NX_IRF_quarterly(:,ii)=sum(out_withshock(find(strcmp('NX', endo_names)),(ii-1)*3+1:ii*3)); %absolute deviation from EMAS/SS of 0
    CA_IRF_quarterly(:,ii)=sum(out_withshock(find(strcmp('CA', endo_names)),(ii-1)*3+1:ii*3)); %absolute deviation from EMAS/SS of 0
end

figure
%Debt to GDP ratio
subplot(3,1,1)
D_Y_quarterly_mean=ergodicmean_no_shocks(find(strcmp('D', endo_names)),:)/(3*exp(ergodicmean_no_shocks(find(strcmp('Y', endo_names)),:)))*100; %mean for deviation from it
D_Y_IRF=D_IRF_quarterly./Y_IRF_quarterly*100; %evolution of debt and GDP, in levels, not in deviations from SS
plot(1:n_quarters,D_Y_IRF,'b-',1:n_quarters,D_Y_quarterly_mean*ones(1,n_quarters),'r--','LineWidth',1.5)
title('D/Y','FontSize',14)
axis tight
set(gca,'FontSize',12)
%Current account to GDP ratio
subplot(3,1,2)
CA_Y_IRF_quarterly=CA_IRF_quarterly./Y_IRF_quarterly*100;
plot(1:n_quarters,CA_Y_IRF_quarterly,1:n_quarters,zeros(1,n_quarters),'r--','LineWidth',1.5)
title('CA/Y','FontSize',14)
set(gca,'FontSize',12)
axis tight
%Net Export to GDP ratio
subplot(3,1,3)
NX_Y_quarterly_mean=ergodicmean_no_shocks(find(strcmp('NX', endo_names)),:)/exp(ergodicmean_no_shocks(find(strcmp('Y', endo_names)),:))*100;
NX_Y_percent_IRF_quarterly=NX_IRF_quarterly./Y_IRF_quarterly*100-NX_Y_quarterly_mean;
plot(1:n_quarters,NX_Y_percent_IRF_quarterly,1:n_quarters,zeros(1,n_quarters),'r--','LineWidth',1.5)
title('NX/Y','FontSize',14)
axis tight
set(gca,'FontSize',12)
exportgraphics(gcf, fullfile(output_dir, ['Current_Account',country_string,end_save_string,'.eps']), 'ContentType','vector');


if estimation 
    param_names = cellstr(M_.param_names);
    p = @(name) M_.params(strcmp(name,param_names));
    x_start=[p('sigma_x'),p('phipar'),p('D_bar'),exp(p('Phi'))]; %use calibration as starting point
    target=[moments_emp(1:3);moments_emp(8)]'; %define target moments
    %optimizer options
    H0 = 1e-2*eye(length(x_start)); %Initial Hessian 
    crit = 1e-7; %Tolerance
    nit = 1000; %Number of iterations
    %make sure Dynare does not print out stuff during runs
    options_.nocorr=1;
    options_.noprint=1;
    options_.verbosity=0;

    %options_.qz_criterium = 1+1e-6; %required because it is empty by default, leading to a crash in k_order_pert
    [shock_mat]=generate_FGRU_shocks(estimation_replications,winsorizing_dummy);
    [fhat,xhat] = csminwel(@smm_diff_function,x_start,H0,[],crit,nit,target,estimation_replications,shock_mat(:,:,1:estimation_replications),M_,oo_,options_);

end

clear  out_withshock shock_mat out_noshock winsorizing temp log_deviations_SS_noshock; %delete big matrices before saving
save(fullfile(output_dir,[country_string,'_',end_save_string,'.mat']), 'moments_*','FGRU_moments','row_names','column_names','stdevs','ergodicmean_no_shocks','nx_y_EMAS','IRFS*','D_Y_IRF','D_Y_quarterly_mean','CA_Y_IRF_quarterly','NX_Y_percent_IRF_quarterly','M_','oo_','options_');
if estimation
    save(fullfile(output_dir,[country_string,'_',end_save_string,'.mat']), 'fhat','xhat','target','-append');
end %save results

end

function [trend,cycle] = local_hpfilter(y,lambda)
% Standard two-sided HP filter; avoids Econometrics Toolbox API changes.
y = y(:);
n = numel(y);
D = diff(speye(n),2,1);
trend = (speye(n)+lambda*(D'*D))\y;
cycle = y-trend;
end
