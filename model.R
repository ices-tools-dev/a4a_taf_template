# model.R - Run analysis, write model results
# a4a_taf_template/model.R

# Authors: Ernesto JARDIM <ernesto.jardim@ipma.pt>
#          Colin MILLAR <colin.millar@ices.dk>
#          Iago MOSQUEIRA <iago.mosqueira@wur.nl>
#
# Distributed under the terms of the EUPL-1.2

# Before: data/data.rda

# After: model/model.rda
#   - fit: model fit, a4aFitSA
#   - resid: git residuals, a4aFitResiduals
#   - hind_idx: hindcasted indices, list (FLIndices)
#   - retros: retrospective runs, FLStocks
#   - sim: simulated fit, a4aFitSA
#   - diags_catch: catch diagnostics, a4aFitCatchDiagn


mkdir("model")
load("data/data.rda")

# RUN stuff
source("model_a4a.R")
source("model_forecast.R")


