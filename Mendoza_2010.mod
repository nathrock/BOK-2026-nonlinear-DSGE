// Mendoza (2010, AER): small open economy with collateral constraints.
// Adapted from Oliver de Groot's m10aer_obc_lev.mod (April 2016),
// associated with de Groot, Durdu and Mendoza, JIE (2025).
// Self-contained teaching version; parameters from supplied MAT-files.
//
// Run one solution at a time:
// dynare Mendoza_2010 -DSOLUTION=1   // always binding, first order
// dynare Mendoza_2010 -DSOLUTION=2   // always binding, second order
// dynare Mendoza_2010 -DSOLUTION=3   // occasionally binding, OccBin
// Default: OccBin. Capital kk and bonds bb are end-of-period stocks.
// OccBin's reference regime is economically binding; its named alternative
// regime SLACK is activated when the reference multiplier becomes negative.

@#ifndef SOLUTION
    @#define SOLUTION = 3
@#endif

@#ifndef SHOCKSIZE
    @#define SHOCKSIZE = 1
@#endif

@#ifndef HORIZON
    @#define HORIZON = 40
@#endif

var cc ii ll lmb lmc mu rk rr ww ya yy wk qq kk bb vv
    sa sp sr brc lev bby ccy iiy tb tby ca cay gvt sv;
varexo e_sa e_sp e_sr;
parameters alf bet dlt gamm gov iot nuu omg phi ppp prd tht wrr kap
    rh_sa rh_sp rh_sr sd_sa sd_sp sd_sr sd_sasr;

alf = 0.3054;
bet = 0.9200;
dlt = 0.0880;
gamm = 2;
gov = 0.1686;
iot = 0.5924;
nuu = 0.2579;
omg = 1.8461;
phi = 2.7500;
ppp = 1.0278;
prd = 6.9820;
tht = 1;
wrr = 0.0857;
kap = 0.2000;
rh_sa = 0.5545;
rh_sp = 0.7371;
rh_sr = 0.5545;
sd_sa = 0.0101;
sd_sp = 0.0226;
sd_sr = 0.0156;
sd_sasr = -0.0047;

model;
    # eta = 1-alf-iot;
    # p = ppp*exp(sp);
    # wedge = 1+nuu*(rr-1+mu*rr);

    [name='Resource constraint']
    cc+ii+gvt+bb/rr = yy-p*vv-(rr-1)*wk+bb(-1);

    [name='Bond Euler equation']
    1 = bet*rr*lmb(+1)/lmb+mu;

    [name='Capital Euler equation']
    qq = bet*lmb(+1)/lmb*(rk(+1)+1-dlt
         +phi*(kk(+1)/kk-1)+phi/2*(kk(+1)/kk-1)^2)
         +mu*kap*qq;

    [name='Marginal utility of consumption']
    lmb*(1+gov) = (cc-tht*ll^omg/omg)^(-gamm);

    [name='Labor supply']
    ww = (1+gov)*tht*ll^(omg-1);

    [name='Investment']
    ii = dlt*kk(-1)+(kk-kk(-1))*(1+phi/2*(kk/kk(-1)-1));

    [name='Labor demand']
    ww*wedge = iot*yy/ll;

    [name='Marginal product of capital']
    rk = alf*yy/kk(-1);

    [name='Intermediate input demand']
    p*wedge = eta*yy/vv;

    [name='Normalized multiplier']
    mu = lmc/lmb;

    [name='Collateral slack (scaled by GDP)']
    brc = (bb+rr*(-rr*wk+kap*qq*kk))/ya;

@#if SOLUTION == 3
    [name='Collateral regime', relax='SLACK']
    brc = 0;
    [name='Collateral regime', bind='SLACK']
    mu = 0;
@#else
    [name='Always-binding collateral constraint']
    brc = 0;
@#endif

    rr = (1+wrr)*exp(sr);
    yy = prd*exp(sa)*kk(-1)^alf*ll^iot*vv^eta;
    ya = yy-p*vv;
    wk = nuu*(ww*ll+p*vv);
    qq = 1+phi*(kk/kk(-1)-1);
    gvt = gov*cc;
    lev = (bb/rr-rr*wk)/(qq*kk);
    bby = bb/ya;
    ccy = cc/ya;
    iiy = ii/ya;
    tb = ya-cc-ii-gvt;
    tby = tb/ya;
    ca = bb(-1)-bb;
    cay = ca/ya;
    sv = bb-bb(-1)+ii;

    // Original symmetric shock loading matrix, independent unit innovations.
    sa = rh_sa*sa(-1)+sd_sa*e_sa+sd_sasr*e_sr;
    sp = rh_sp*sp(-1)+sd_sp*e_sp;
    sr = rh_sr*sr(-1)+sd_sasr*e_sa+sd_sr*e_sr;
end;

steady_state_model;
    sa = 0;
    sp = 0;
    sr = 0;
    rr = 1+wrr;
    qq = 1;
    mu = 1-bet*rr;
    rk = (1-mu*kap)/bet-1+dlt;
    // Temporary ratios: gross output, imports and labor per unit of capital.
    ss_eta = 1-alf-iot;
    ss_wedge = 1+nuu*(rr-1+mu*rr);
    ss_yk = rk/alf;
    ss_vk = ss_eta*ss_yk/(ppp*ss_wedge);
    ss_lk = (ss_yk/(prd*ss_vk^ss_eta))^(1/iot);
    ww = iot*ss_yk/(ss_lk*ss_wedge);
    ll = (ww/((1+gov)*tht))^(1/(omg-1));
    kk = ll/ss_lk;
    yy = ss_yk*kk;
    vv = ss_vk*kk;
    ya = yy-ppp*vv;
    wk = nuu*(ww*ll+ppp*vv);
    bb = rr*(rr*wk-kap*kk);
    ii = dlt*kk;
    cc = (ya-ii-(rr-1)*wk+bb*(1-1/rr))/(1+gov);
    gvt = gov*cc;
    lmb = (cc-tht*ll^omg/omg)^(-gamm)/(1+gov);
    lmc = mu*lmb;
    brc = 0;
    lev = -kap;
    bby = bb/ya;
    ccy = cc/ya;
    iiy = ii/ya;
    tb = ya-cc-ii-gvt;
    tby = tb/ya;
    ca = 0;
    cay = 0;
    sv = ii;
end;

@#if SOLUTION == 3
    occbin_constraints;
        // Switch to slack if binding would require a negative multiplier.
        // Return to binding if the slack solution violates collateral.
        name 'SLACK'; bind mu < -1e-8; relax brc < -1e-8;
    end;
@#endif

shocks;
    var e_sa; stderr 1;
    var e_sp; stderr 1;
    var e_sr; stderr 1;
end;

steady;
resid;
check;

@#if SOLUTION == 1
    stoch_simul(order=1, irf=40, irf_shocks=(e_sr), nograph) ya cc ii bb qq mu brc tby;
@#elseif SOLUTION == 2
    stoch_simul(order=2, pruning, irf=40, irf_shocks=(e_sr), nograph) ya cc ii bb qq mu brc tby;
@#elseif SOLUTION == 3
    shocks(surprise);
        var e_sr;
        periods 1;
        values @{SHOCKSIZE};

        var e_sa;
        periods 1;
        values (@{SHOCKSIZE}*0.0047/0.0101);
    end;

    occbin_setup;
    occbin_solver(simul_periods=@{HORIZON},
                  simul_check_ahead_periods=100);
@#endif
