function [q,Guq,GUq] = BPRT_GIRF(M_,opt,dr,sim3,settings)
% BPRT_GIRF  Nested Monte Carlo GIRFs for unemployment and uncertainty.
% Inputs: Dynare model, options, decision rules, ergodic simulation,
% and simulation settings (see BPRT_Figure2.m).
% Outputs: quarterly time vector and GIRFs (level, volatility columns).

H = settings.H;
h = settings.h;
R = settings.R;
J = settings.J;
shocksize = settings.shocksize;
burn = settings.burn;
quarter_average = settings.quarter_average;
seed = settings.seed;
progress_interval = settings.progress_interval;

assert(H>=3 && mod(H,3)==0,'H must be a positive multiple of 3.');
assert(opt.order==3 && opt.pruning,'Third-order pruning required.');
assert(R>=1 && mod(R,1)==0 && J>=2 && mod(J,1)==0, ...
    'R and J must be integers, with R>=1 and J>=2.');
assert(h>=1 && mod(h,1)==0 && burn>=0 && mod(burn,1)==0, ...
    'Invalid forecast horizon or burn-in.');
assert(progress_interval>=1 && mod(progress_interval,1)==0, ...
    'Invalid progress interval.');

assert(exist('simult_','file') ~= 0,'Dynare must be on MATLAB path.');
assert(M_.maximum_lag == 1,'This script assumes one endogenous lag.');
assert(size(sim3,2)>burn+3,'Insufficient ergodic simulation.');

names = strtrim(cellstr(M_.endo_names));
exonames = strtrim(cellstr(M_.exo_names));
iu = find(strcmp(names,'u'));
iy = find(strcmp(names,'y'));
ia = find(strcmp(exonames,'e_a'));
isv = find(strcmp(exonames,'e_sv'));
assert(all([numel(iu),numel(iy),numel(ia),numel(isv)]==1), ...
    'Check endogenous and shock names.');
shockids = [ia,isv];
ne = M_.exo_nbr;
L = chol(M_.Sigma_e,'lower');
assert(abs(M_.Sigma_e(ia,isv))<1e-12,'Independent shocks assumed.');

% Ergodic mean and normalization in equation (17).
S = sim3(:,burn+1:end);
y0 = mean(S,2);
assert(all(S(iy,:)>0),'Nonpositive simulated output.');
% Quarterly output growth normalization (BPRT 2024)
nQ = floor(size(S,2)/3);
yq = mean(reshape(S(iy,1:3*nQ),3,nQ),1);
sd_dy = std(diff(log(yq)),1);
assert(sd_dy>0 && isfinite(sd_dy),'Invalid normalization.');

% Start parallel pool if one is not already running.
if isempty(gcp('nocreate'))
    parpool(settings.pool_type);
end

% Create reproducible random number streams.
stream = parallel.pool.Constant( ...
    @() RandStream('Threefry','Seed',seed));

streamCleanup = onCleanup(@() delete(stream));

% Initialize progress reporting.
D = parallel.pool.DataQueue;
reportProgress(R,progress_interval,true);
listener = afterEach(D,@(~) reportProgress(R,progress_interval));
listenerCleanup = onCleanup(@() delete(listener));

% Store paired responses (monthly, including initial period).
Gu = zeros(H+1,2,R);
GU = zeros(H+1,2,R);

parfor r = 1:R

    % Assign a reproducible substream to each outer replication.
    rs = stream.Value;
    rs.Substream = r;

    % Local storage for this outer replication.
    Gu_r = zeros(H+1,2);
    GU_r = zeros(H+1,2);

    % Generate outer innovations.
    E0 = randn(rs,H,ne)*L';
    E = {E0,E0,E0};

    % Impose level and volatility shocks.
    for s = 1:2
        js = shockids(s);
        E{s+1}(1,js) = shocksize*sqrt(M_.Sigma_e(js,js));
    end

    % Simulate baseline and conditional paths.
    Y = cell(1,3);
    for s = 1:3
        Y{s} = bprt_path(M_,opt,y0,dr,E{s});
    end

    % Compute unemployment responses.
    for s = 1:2
        Gu_r(:,s) = 100*(Y{s+1}(iu,:)-Y{1}(iu,:))';
    end

    % Compute uncertainty responses.
    for t = 1:H

        % Replay identical history to preserve all pruned components.
        % Inner innovations are shared across all three histories.
        F = reshape(randn(rs,h*J,ne)*L',h,J,ne);
        Z = zeros(J,3);

        for j = 1:J
            Fj = reshape(F(:,j,:),h,ne);

            for s = 1:3
                P = bprt_path(M_,opt,y0,dr,[E{s}(1:t,:);Fj]);
                yf = P(iy,end);

                assert(isfinite(yf) && yf>0, ...
                    'Invalid forecast output.');

                Z(j,s) = log(yf);
            end
        end

        % Normalize conditional uncertainty.
        U = std(Z,1,1)/sd_dy;
        GU_r(t+1,:) = 100*(U(2:3)-U(1));

    end

    % Store results in sliced arrays.
    Gu(:,:,r) = Gu_r;
    GU(:,:,r) = GU_r;

    % Notify client that an outer replication is complete.
    send(D,1);

end

% Release random number stream resources.
clear streamCleanup;

% Quarterly aggregation; initial response is zero by construction.
Gum = mean(Gu,3); GUm = mean(GU,3);
if quarter_average
    Guq = [zeros(1,2); reshape(mean(reshape(Gum(2:end,:),3,H/3,2),1),H/3,2)];
    GUq = [zeros(1,2); reshape(mean(reshape(GUm(2:end,:),3,H/3,2),1),H/3,2)];
else
    Guq = Gum(1:3:end,:); GUq = GUm(1:3:end,:);
end
q = (0:H/3)';

end

function Y = bprt_path(M,opt,y0,dr,E)
    Y = simult_(M,opt,y0,dr,E,opt.order);
    assert(size(Y,2)==size(E,1)+1,'Unexpected simult_ output dimensions.');
    assert(isreal(Y) && all(isfinite(Y(:))),'Invalid simulated path.');
end

function reportProgress(R,progress_interval,reset)

    persistent completed startTime

    if nargin > 2 && reset
        completed = 0;
        startTime = tic;
        return
    end

    completed = completed + 1;

    if mod(completed,progress_interval)==0 || completed==R

        elapsed = toc(startTime);
        remaining = elapsed*(R-completed)/completed;

        fprintf(['Completed %d of %d (%5.1f%%) | ' ...
                 'Elapsed: %.1f min | Remaining: %.1f min\n'], ...
                 completed,R,100*completed/R, ...
                 elapsed/60,remaining/60);
    end

end