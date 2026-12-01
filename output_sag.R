# output_sag.R - Prepare and upload stock assessment group (SAG) data
# a4a_taf_template/output_sag.R

# Authors: Ernesto JARDIM <ernesto.jardim@ipma.pt>
#          Colin MILLAR <colin.millar@ices.dk>
#          Iago MOSQUEIRA <iago.mosqueira@wur.nl>
#
# Distributed under the terms of the EUPL-1.2

# Before:
# After:

library(icesSAG)
library(FLasher)

# LOAD model results
load("model/model.rda")
load("model/forecast.rda")
load("data/data.rda")

iy <- range(stk)["maxyear"]
y0 <- range(stk)["minyear"]

# GET advice forecast
fut <- window(futs$advice, end=iy)

# DATA
fishdata <- stockFishdata(seq(y0, iy))

# --- SAG

# INFO {{{
info <- stockInfo(StockCode="ple.27.420", AssessmentYear=iy,
  Purpose = "Advice", StockCategory=1, ContactPerson="name.surname@inst.co",
  
  # A: Age based (like VPA, SCA, SAM) 
  # CHECK: a4a code
  ModelType="A", ModelName="a4a",
  
  # rec
  RecruitmentDescription="Recruitment", RecruitmentAge=1,
  # NE3: Number of individuals in thousands (x1000) (fisheries) 
  RecruitmentUnits="NE3",
  
  # ssb
  StockSizeDescription="Spawning Stock Biomass",
  StockSizeUnits="t",
  
  # catch
  CatchesLandingsUnits="t",
  # F
  FishingPressureDescription="F",
  FishingPressureUnits="",
  # CIs
  ConfidenceIntervalDefinition="2*sd",

  # REFPTS

  FMSY=c(refpts$Fmsy),
  MSYBtrigger=c(refpts$Btrigger),
  
  Blim=c(refpts$Blim),
  #Flim=c(refpts$Flim),
  
  Bpa=c(refpts$Bpa),
  Fpa=c(refpts$Fpa),
  
  # MAP
  FMGT=c(refpts$Fmsy),
  FMGT_lower=c(refpts$lFmsy),
  FMGT_upper=c(refpts$uFmsy),
  BMGT=c(refpts$Btrigger)
)
# }}}

# DEBUG
info$StockCategory <- 1

# Recruitment
fishdata$Recruitment <- c(iterMedians(rec(fut)))
fishdata$Low_Recruitment <- c(iterProb(rec(fut), 0.025))
fishdata$High_Recruitment <- c(iterProb(rec(fut), 0.975))

# TBiomass
fishdata$TBiomass <- c(iterMedians(stock(fut)))

# StockSize: ssb(fit)
fishdata$StockSize <- c(iterMedians(ssb(fut)))
fishdata$Low_StockSize <- c(iterProb(ssb(fut), 0.025))
fishdata$High_StockSize <- c(iterProb(ssb(fut), 0.975))

# Landings (obs)
fishdata$Landings <- c(landings(stk))

# Discards (model + obs)
# Observed discards
fishdata$Discards <- c(discards(stk))

# Catches (obs)
fishdata$Catches <- c(catch(stk))

# FishingPressure
fishdata$FishingPressure <- c(iterMedians(fbar(fut)))
fishdata$Low_FishingPressure <- c(iterProb(fbar(fut), 0.025))
fishdata$High_FishingPressure <- c(iterProb(fbar(fut), 0.975))

# XML

xmlfile <- createSAGxml(info, fishdata)

# SAVE to file
cat(xmlfile, file="output/ple4.xml")

# UPLOAD 
# options(icesSAG.use_token = TRUE)
# key <- icesSAG::uploadStock(info, fishdata)
# https://www.ices.dk/data/assessment-tools/Pages/stock-assessment-graphs.aspx

# CHECK SAG
# findAssessmentKey('ple.27.420', year=iy, published = TRUE)
