# report.R - Prepare plots and tables for report
# a4a_taf_template/report.R

# Authors: Ernesto JARDIM <ernesto.jardim@ipma.pt>
#         Colin MILLAR <colin.millar@ices.dk>
#         Iago MOSQUEIRA <iago.mosqueira@wur.nl>
#
# Distributed under the terms of the EUPL-1.2

# Before:
# After:

mkdir("report")

# LOAD model results
load("model/model.rda")

# summary of the fit (convergence and etc)
write.taf(xtab2taf(fitSumm(fit), "Metric"), file="report/stddiag_fitsumm.csv")

# PLOT residuals
taf.png("sdiag_residuals_by.png")
print(plot(resid))
dev.off()

# PLOT residuals
taf.png("sdiag_residuals_ba.png")
print(plot(resid, by="age"))
dev.off()

# PLOT residuals
taf.png("sdiag_qq.png")
print(qqmath(resid))
dev.off()

# c@a prediction
taf.png("sdiag_capred.png")
print(plot(fit, stk))
dev.off()

# i@a prediction
taf.png("sdiag_iapred.png")
print(plot(fit, idx))
dev.off()

# PLOT retrospective results
taf.png("sdiag_retro.png")
print(plot(retros))
dev.off()

# PLOT hindcasting indices
taf.png("sdiag_hindcast_indices.png")
print(plotXval(idx, hind_idx) + guides(colour = guide_legend(nrow = 1)))
dev.off()

