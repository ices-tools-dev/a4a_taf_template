#====================================================================
# model.R - Run analysis, write model results
# a4a_taf_template/model.R
#
## Authors: Ernesto JARDIM <ernesto.jardim@ipma.pt>
#          Colin MILLAR <colin.millar@ices.dk>
#          Iago MOSQUEIRA <iago.mosqueira@wur.nl>
#
# Distributed under the terms of the EUPL-1.2
#
## Before: data/data.rda
#
## After: model/model.rda
#   - fit: model fit, a4aFitSA
#   - resid: git residuals, a4aFitResiduals
#   - hind_idx: hindcasted indices, list (FLIndices)
#   - retros: retrospective runs, FLStocks
#   - sim: simulated fit, a4aFitSA
#   - diags_catch: catch diagnostics, a4aFitCatchDiagn
#====================================================================

#--------------------------------------------------------------------
## model setup
#--------------------------------------------------------------------

# F model
fmod <- ~ s(age, k = 6) + s(year, k=12) + ti(age, year, k = c(4, 10))

# SR model
srmod <- ~factor(year)

# N1 model
n1mod <- ~s(age, k = 3)

# Q model
qmod <- list(~s(age, k = 6), ~s(age, k = 5), ~s(age, k = 6))

#--------------------------------------------------------------------
## model fit
#--------------------------------------------------------------------

fit <- sca(stk, idx, fmodel=fmod, qmodel=qmod, srmodel=srmod, n1model=n1mod)

# OUTPUT run

# deterministic
run <- stk + fit

# stochastic (estimation error only)
run_sim <- stk + simulate(fit, its)

#--------------------------------------------------------------------
## model check
#--------------------------------------------------------------------

# CHECK convergence
fitSumm(fit)['convergence',]
fitSumm(fit)['maxgrad',]

#--------------------------------------------------------------------
## model diagnostics
#--------------------------------------------------------------------

# COMPUTE residuals
resid <- residuals(fit, stk, idx)

# COMPUTE catch diagnostics
diags_catch <- computeCatchDiagnostics(fit, stk)

# RUN retrospective

retros <- retro(fit, stk = stk, idxs = idx, peels = 5)

# RUN hindcast analysis

hind <- a4ahcxval(stk, idx, nyears = nyr, nsq = nsq,
  fmodel=fmod, qmodel=qmod, srmodel=srmod, n1model=n1mod)

hind_idx <- hind$indices

# RUN self test
fits0 <- simulate(fit, its, obserror=TRUE)
stks0 <- stk + fits0
idxs0 <- idx + fits0
stfit <- sca(stks0, idxs0, , fmodel=fmod, qmodel=qmod, srmodel=srmod, n1model=n1mod)
ststk <- stks0 + stfit

#--------------------------------------------------------------------
## model output
#--------------------------------------------------------------------
save(stk, idx, fit, run, resid, hind_idx, run_sim, diags_catch, refpts, retros, ststk, file = "model/model.rda", compress = "xz")

# -- McMC

# source("model_mcmc.R", echo = TRUE)

# source("model_forecast.R", echo = TRUE)

# SAVE model output
# save(stk, idx, fit, run, resid, hind_idx, sim, diags_catch,
#   file = "model/model_mcmc.rda", compress = "xz")
