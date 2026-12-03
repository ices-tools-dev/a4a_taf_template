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


# CHECK changes in CV by year
p <- plot(iterCVs(ssb(run_sim)) %/% iterCVs(ssb(run_sim))[,1]) +
  geom_hline(yintercept=1, linetype="dashed", color="red") +
  ylab("CV ratio")

taf.png("xdiag_ssbcvrat.png")
print(p)
dev.off()

p <- plot(iterCVs(rec(run_sim)) %/% iterCVs(rec(run_sim))[,1]) +
  geom_hline(yintercept=1, linetype="dashed", color="red") +
  ylab("CV ratio")

taf.png("xdiag_reccvrat.png")
print(p)
dev.off()

p <- plot(iterCVs(fbar(run_sim)) %/% iterCVs(rec(run_sim))[,1]) +
  geom_hline(yintercept=1, linetype="dashed", color="red") +
  ylab("CV ratio")

taf.png("xdiag_fcvrat.png")
print(p)
dev.off()

# CATCH estimation
taf.png("xdiag_cdiag.png")
plot(diags_catch)
dev.off()

# CATCH estimation
taf.png("xdiag_cdiag.png")
plot(diags_catch)
dev.off()

# self test
p <- plot(FLStocks(fit=run_sim, refit=ststk))
taf.png("xdiag_st.png")
print(p)
dev.off()
