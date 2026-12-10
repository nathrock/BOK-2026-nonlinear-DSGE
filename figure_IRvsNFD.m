clear; clc; close all

% Load data
filename = 'data/data.xlsx';
data = readtimetable(filename,'Range','A4', ...
    'VariableNamingRule','preserve');
data = data(data.Time >= datetime(2010,1,1),:);

% Extract variables
debt = data.("KOR Net Foreign Debt to GDP");
spread = data.("Interest Rate Spread");

%% Scatter plot
figure('Color','w')
h(1) = scatter(100*debt,spread,40,year(data.Time),'filled');
colormap(turbo)
cb = colorbar;
cb.Label.String = 'Year';

xlabel('Net Foreign Debt to GDP (%)')
ylabel('Interest Rate Spread (pp)')
title('Korea: 2000–Present')
xline(0,'k:')
yline(0,'k:')
grid on
box on
set(gca,'FontSize',12)

% Estimate exponential relationship
fun = @(b,d) b(1) + b(2)*(exp(b(3)*d)-1);
b0 = [2,1,1];
bhat = nlinfit(debt,spread,fun,b0);

% Evaluate fitted function
dgrid = linspace(min(debt),max(debt),500)';
spreadfit = fun(bhat,dgrid);

% Plot exponential best fit
hold on
h(2) = plot(100*dgrid,spreadfit,'r-','LineWidth',2);
legend(h,{'Data','Exponential fit'},'Location','northwest')

% Save figure as pdf
exportgraphics(gcf,'figures/IRvsNFD.pdf', ...
    'ContentType','vector');

%% Time trend in years
dates = data.Time;
t = years(dates-dates(1));
t = t-mean(t);

% Exponential specification with time trend
fun = @(b,x) b(1) ...
    + b(2)*expm1(b(3)*x(:,1))/b(3) ...
    + b(4)*x(:,2);

% Estimate parameters
X = [debt,t];
b0 = [1,1,0.5,0];
[b,R,J,CovB] = nlinfit(X,spread,fun,b0);

% Confidence intervals
CI = nlparci(b,R,'Covar',CovB);

% Display results
results = table(b(:),CI(:,1),CI(:,2), ...
    'VariableNames',{'Estimate','Lower95','Upper95'}, ...
    'RowNames',{'Alpha','Phi','Gamma','Delta'});
disp(results)

% Export as tex
fid = fopen('tables/IRvsNFD.tex','w');
params = {'$\alpha$','$\phi$','$\gamma$','$\delta$'};
for i = 1:numel(b)
    fprintf(fid,'%-9s & %7.4f & %7.4f & %7.4f \\\\\n', ...
        params{i},b(i),CI(i,1),CI(i,2));
end
fclose(fid);

%% Restricted model: linear in debt and time
Xlin = [ones(size(debt)),debt,t];
blin = Xlin\spread;
RSSlin = sum((spread-Xlin*blin).^2);

% Unrestricted model: exponential in debt
RSSexp = sum(R.^2);

% F-test
n = numel(spread);
k = numel(b);
q = 1;

F = ((RSSlin-RSSexp)/q)/(RSSexp/(n-k));
pval = 1-fcdf(F,q,n-k);

fprintf('F-statistic: %.4f\n',F)
fprintf('p-value:     %.4f\n',pval)

% Export test results to LaTeX
fid = fopen('tables/IRvsNFD_test.tex','w');
fprintf(fid,'$F$-statistic & %.4f \\\\\n',F);
fprintf(fid,'$p$-value    & %.4f \\\\\n',pval);
fclose(fid);