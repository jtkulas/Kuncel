## By Thursday student meeting (7/9), have files merged

responses_ee <- read.csv("../Kuncel/newlatencies/responses_rows EE.csv")
responses_kt <- read.csv("../Kuncel/newlatencies/responses_rows KT.csv")

ee_latencies <- read.csv("../Kuncel/newlatencies/latency_events_rows (ee).csv")
kt_latencies <- read.csv("../Kuncel/newlatencies/latency_events_rows (kt).csv")

## Use responses to indicate start and end, then append latency data that is between those two times -- make latency data wide, then append

library(lubridate)

ee_latencies$when <- ymd_hms(ee_latencies$recorded_at)
kt_latencies$when <- ymd_hms(kt_latencies$recorded_at)

## taking out test cases (April 7)
ee_screened <- ee_latencies[ee_latencies$recorded_at >= as.Date("2026-04-08"), ]
kt_screened <- kt_latencies[kt_latencies$recorded_at >= as.Date("2026-04-08"), ]

ee_screened$counter <- "Edwards First"
kt_screened$counter <- "KT First"

together <- rbind(ee_screened, kt_screened)

## wide for matching with responses
library(tidyverse)
widelats <- pivot_wider(together, 
                         id_cols=c(session_token, counter),
                         names_from=page_id,
                         values_from=c(latency_ms, when))

###########################################################
###########################################################
###########################################################
###########################################################
###########################################################
## actual responses
responses_ee$start <- ymd_hms(responses_ee$time_start)
responses_ee$end   <- ymd_hms(responses_ee$time_end)
responses_kt$start <- ymd_hms(responses_kt$time_start)
responses_kt$end   <- ymd_hms(responses_kt$time_end)

allresponses <- rbind(responses_ee,responses_kt)
all_screened <- allresponses[allresponses$start >= as.Date("2026-04-08"), ]

##########################################################
##########################################################
##########################################################
##########################################################
## together

all_screened$time_end   <- ymd_hms(all_screened$time_end)
all_screened$time_start <- ymd_hms(all_screened$time_start)
widelats$when_interlude <- ymd_hms(widelats$when_interlude)      ## changed from widelats$ 10/3/25

resplat <- widelats %>%
  full_join(
    all_screened,
    by = join_by(
      when_interlude >= time_start,
      when_interlude <= time_end
    )
  )

cleanedresplat <- resplat[,-c(459:774, 787:795)]                    
#write.csv(cleanedresplat, "C:\\Kulas\\Git\\Kuncel\\newlatencies\\StoutData.csv")
