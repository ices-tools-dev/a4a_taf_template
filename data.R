# data.R - Prepare data, write CSV data tables
# a4a_taf_template/data.R

# Authors: Ernesto JARDIM <ernesto.jardim@ipma.pt>
#         Colin MILLAR <colin.millar@ices.dk>
#         Iago MOSQUEIRA <iago.mosqueira@wur.nl>
#
# Distributed under the terms of the EUPL-1.2

# Before:
# After:

## call session config
source("config.R")

##
mkdir("data")

# LOAD data
load("boot/data/ple4_stock.RData")
load("boot/data/ple4_idx.RData")

# SUBSET
stk <- window(ple4, start=1990)
idx <- window(ple4.indices[c(2,3,5)], start=1990)

# BUILD refpts
rp <- read.csv("boot/data/reference_points.csv")
refpts <- FLPar(Btrigger=rp$Btrigger, Fmsy=rp$Fmsy, Blim=rp$Blim, Bpa=rp$Bpa, Flim=rp$Flim, Fpa=rp$Fpa, lFmsy=rp$lFmsy, uFmsy=rp$uFmsy)

# LOAD tac
tacs <- read.csv("boot/data/tac.csv")

# SAVE

save(stk, idx, refpts, tacs, file="data/data.rda", compress="xz")
