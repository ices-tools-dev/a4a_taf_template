#====================================================================
# config.R - configuration file for the session, libraries and etc
# a4a_taf_template/config.R
#
# Authors: Ernesto JARDIM <ernesto.jardim@ipma.pt>
#         Colin MILLAR <colin.millar@ices.dk>
#         Iago MOSQUEIRA <iago.mosqueira@wur.nl>
#
# Distributed under the terms of the EUPL-1.2
#
# Before:
# After:
#====================================================================

## libraries
library(FLasher)
library(FLa4a)
library(icesAdvice)
library(doFuture)
plan(multisession, workers = 3)
library(flextable)
library(ggplotFL)
library(patchwork)
library(ggrepel)

# if the package is installed by SOFTWARE.bib
taf.library(FLWG)
taf.library(a4adiags)

## settings
dy <- 2017 # data year
iy <- dy + 1 # intermediate year
ay <- iy + 1 #
fy <- ay + 1 #

set.seed(697)
its <- 500
nyr <- 5
nsq <- 3
