data <- read.csv("C:\\Kulas\\Git\\Kuncel\\newlatencies\\StoutDataFINAL.csv")

poslin <- data[,c(12,14,55:59,61:65,282,284,320,322,324,326,328,330,332,334,336,338)]

library(dplyr)
library(ggplot2)

poslin$edposlinear_1EH_ <- case_when(
  poslin$edposlinear_1EH_ <= 3  ~ "low",
  poslin$edposlinear_1EH_ >= 4 & poslin$edposlinear_1EH_ <= 6  ~ "moderate",
  poslin$edposlinear_1EH_ >= 7 ~ "high"
)

ggplot(poslin, aes(x = edposlinear_1EH_, y = latency_ms_edPositiveLinear1a)) +
  geom_bar(stat = "summary", fun = "mean") 

