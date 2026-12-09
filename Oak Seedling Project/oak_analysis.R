## -----------------------------------------------------------------------------------------------
library(tidyverse)
library(readxl)
library(broom)
library(kableExtra)


## -----------------------------------------------------------------------------------------------
setwd("~/Documents/GitHub/IntroQuantF26/Oak Seedling Project")

Height_Data_Raw <- 
  read_excel("Oak Data Entry MCRS Field Trip.xlsx", 
             sheet = "Seedling Heights")

Moist_Data_Raw <- 
  read_excel("Oak Data Entry MCRS Field Trip.xlsx", 
             sheet = "Soil Moisture")

#SPAD_Data_Raw <- 
#  read_excel("Oak Data Entry MCRS Field Trip.xlsx", 
    #         sheet = "SPAD", 
     #        na = "NA")

#licor_wrong <- 
#  read_excel("Oak Data Entry MCRS Field Trip.xlsx",
       #      sheet = "LICOR")

#licor_wrong <- 
 # read_excel("Oak Data Entry MCRS Field Trip.xlsx",
        #     sheet = "ALL_Licor_Ignore")


## -----------------------------------------------------------------------------------------------
#LICOR_Data_Raw_NAMES <- 
  #read_excel("Oak Data Entry MCRS Field Trip.xlsx",              
      #       sheet = "LICOR", 
       #      n_max = 3, 
        #     col_names = FALSE, 
         #    col_types = "text") |> 
  #summarise(across(.fns = paste, collapse = "_")) |> #if we have two cells, put in #same name paste
  #unlist() |> 
  #unname()

#LICOR_Data_Raw <- 
 # read_excel("Oak Data Entry MCRS Field Trip.xlsx",  
  #           sheet = "LICOR", 
   #          skip = 3, 
    #         col_names = LICOR_Data_Raw_NAMES,
     #        col_types = "text")


#ALL_Licor_NAMES <- 
#  read_excel("Oak Data Entry MCRS Field Trip.xlsx", 
 #            sheet = "ALL_Licor_Ignore", 
  #           n_max = 3, 
   #          col_names = FALSE, 
    #         col_types = "text") |> 
  #summarise(across(.fns = paste, collapse = "_")) |> 
  #unlist() |> 
  #unname()

#ALL_Licor <- 
 # read_excel("Oak Data Entry MCRS Field Trip.xlsx", 
  #           sheet = "ALL_Licor_Ignore", 
   #          skip = 3, 
    #         col_names = ALL_Licor_NAMES, 
     #        col_types = "text")

#LICOR_Data_Raw <- full_join(LICOR_Data_Raw, ALL_Licor)


## -----------------------------------------------------------------------------------------------
#licor_wanted <- LICOR_Data_Raw |> 
 # select(SYS_Date_YYYYMMDD, `PORO_E_apparent_mmol+1m-2s-1`, Treatment_NA_NA, `USERDEF_Block Number_NA`, `USERDEF_Tag Number_NA`) #selecting for #date, transpiration, and treatment #colomns

#glimpse(licor_wanted) #all variables are characters

#levels(licor_wanted$Treatment_NA_NA) #null value, want to see each level of treatment


#fixing levels = null values bc treatment is character, not a factor
#licor_wanted_clean <- licor_wanted |>  
 # mutate(treatment = (as.factor(Treatment_NA_NA))) |> #switching to factor from character to #see levels
  #select(treatment, SYS_Date_YYYYMMDD, `PORO_E_apparent_mmol+1m-2s-1`, `USERDEF_Block Number_NA`, `USERDEF_Tag Number_NA`) |> #remove old date #colomn
  #rename(date = SYS_Date_YYYYMMDD, transpiration = `PORO_E_apparent_mmol+1m-2s-1`, Block = `USERDEF_Block Number_NA`, tag_number = `USERDEF_Tag Number_NA`) #rename #colomns to simpler #names


#changing transpiration colomn to numeric
#licor_wanted_clean$transpiration <- as.numeric(licor_wanted_clean$transpiration)

#licor_wanted_clean <- licor_wanted_clean |> 
 # group_by(tag_number) |> 
  #mutate(mean_transp = mean(transpiration)) |>  #mean transpiration colomn added to df
  #select(!transpiration) |> 
  #unique() |> 
  #drop_na() #removing na rows


#levels(licor_wanted_clean$treatment) #levels are ??, AC, DT, NR, OS


#Removing unnecessary data
#licor_wanted_clean <- licor_wanted_clean |> 
 # filter(treatment != "??", treatment != "NR") #removing ?? data 



## -----------------------------------------------------------------------------------------------
#selecting for colomns with volumetric water content and date
moist_wanted <- Moist_Data_Raw |>
  select(VWC1_perc, VWC2_perc, VWC3_perc, Treatment, Date, Block)

#levels(moist_wanted$Treatment) #null values

#changing character variable trtment as factor to see levels of trtment
moist_wanted <- moist_wanted |> 
  mutate(treatment = (as.factor(Treatment))) |> 
  select(treatment, Date, VWC1_perc, VWC2_perc, VWC3_perc, Block) #removing old treatment #colomn

levels(moist_wanted$treatment) #4 levels, AC, DT, NR, OS

moist_wanted <- moist_wanted |> 
  filter(treatment != "NR")  

#moist_transp_table <- full_join(moist_wanted, licor_wanted_clean) #x date is datetimeUTC and y date #is character

#fixing y table date character variable, changing to datetime UTC
#licor_wanted_clean$date <-  
 # as.Date(licor_wanted_clean$date, format = "%Y-%m-%d", tz = "UTC")

#moist_transp_table <- full_join(moist_wanted, licor_wanted_clean) #running code again


#removing "NA" values  
#moist_transp_table <- moist_transp_table |>  
 # filter(VWC2_perc != "NA", VWC3_perc != "NA")  


#dropping rest of NAs, should now only have complete soil moisture data and transpiration data
#moist_transp_table <- moist_transp_table |>  
  #drop_na()

#creating colomn with mean soil moisture
#moist_transp_table <- moist_transp_table |> 
#  mutate(across(c(VWC1_perc, VWC2_perc, VWC3_perc), as.numeric)) |> #converting chrtr to #numeric in order to add and get mean
 # mutate(mean_moist = (rowSums(across(c(VWC1_perc, VWC2_perc, VWC3_perc))))/3) |> #calc mean
 # select(treatment, date, Block, mean_moist, tag_number, mean_transp) 



## -----------------------------------------------------------------------------------------------
#aov_model <- lm(log(mean_transp) ~ treatment, data = licor_wanted_clean)

#plot(aov_model, which = 2) #need to log model


## -----------------------------------------------------------------------------------------------
#shapiro.test(aov_model$residuals) #when not logged, p-value = 0.0005
#must log in order to have normal distribution, when logged p-value = 0.5


## -----------------------------------------------------------------------------------------------
#bartlett.test(log(mean_transp) ~ treatment, data =licor_wanted_clean) #variance is equal among #all treatments, p-value = 0.4677



## -----------------------------------------------------------------------------------------------

#anova(aov_model)
#the mean transpiration of coast live oaks does not differ between microhabitats , p>0.05, df = #2.


## -----------------------------------------------------------------------------------------------
#ggplot(licor_wanted_clean) + 
 # aes(x = treatment, y = log(mean_transp), fill = treatment) + 
 # xlab(label = "Treatment") + 
 # ylab(label = "Mean Transpiration") + 
 # geom_boxplot() +
 # geom_jitter()



## -----------------------------------------------------------------------------------------------
#transp.lm <- lm(mean_transp ~ mean_moist, data = moist_transp_table)
#transp.lm 
#summary(transp.lm) #R-squared very low, moisture does not explain transpiration


## -----------------------------------------------------------------------------------------------
#ggplot(moist_transp_table) + 
 # aes(mean_moist, mean_transp) + 
 # xlab(label = "Mean Moisture") + 
 # ylab(label = "Mean Transpiration") + 
 # geom_point() + 
#  geom_smooth(method = "lm", se = FALSE, linetype = "dashed")


## -----------------------------------------------------------------------------------------------
alive_height <- Height_Data_Raw |> #filtering for alive seedlings only
  filter(Dead_Alive == "Alive")

alive_height <- alive_height |>  
  mutate(Treatment = (as.factor(Treatment))) #making treatment a factor
  
levels(alive_height$Treatment) #Adult canopy, dead tree, natural recruits, OA?, open space

alive_height <- alive_height |> #getting rid of NR
  filter(Treatment != "NR") |> 
  select(Date, Block, Tag_Num, Treatment, Sapling_AB_etc, Seedling_Ht_cm, Dead_Alive)

levels(alive_height$Treatment)[levels(alive_height$Treatment) == "OA"] <- "OS" #rename OA to OS

levels(alive_height$Treatment) #it worked yay!


## -----------------------------------------------------------------------------------------------

alive_height |> #counting obs of each treatment
count(Treatment) #sample sizes are relatively equal

alive_height <- alive_height %>%
  mutate(height_log = log(Seedling_Ht_cm)) #logging height

mean_alive_height <- alive_height |> 
  select(Treatment, height_log) |> 
  group_by(Treatment) |> 
  mutate(mean_height_log = mean(height_log), #creating mean, sd, and se of height
         sd = sd(height_log),
         se = sd(height_log)/sqrt(n()))|> 
  select(!height_log) |> 
  unique()

height_plot <- ggplot(mean_alive_height) + 
  aes(x = Treatment, y = (mean_height_log), fill = Treatment) + 
  ylab(label = "log(Mean Height (cm))") +
  geom_col() + 
  geom_errorbar(aes(ymin = (mean_height_log - se), ymax = (mean_height_log + se)), width = 0.2) + 
  geom_text(
    label = c("A", "B", "AB"), #labeling which treatments are dif from each other
    aes(y = mean_height_log + se, x = Treatment), 
    vjust = -1, 
    size = 3) + 
  ylim(0, 4) 

plot(height_plot)


## -----------------------------------------------------------------------------------------------
aov_model_height <- lm(log(Seedling_Ht_cm) ~ Treatment, data = alive_height)

plot(aov_model_height, which = 2)

shapiro.test(aov_model_height$residuals) #when not logged, p-value = 0.004, log = 0.01 BUT observations are above 50, shapiro test not appropriate

bartlett.test(log(Seedling_Ht_cm) ~ Treatment, data = alive_height) #variance is not equal among #all treatments, p-value = 0.0003

aov_table <- anova(aov_model_height) #mean height does differ between microhabitat

anova_table <- tidy(aov_table) |> 
  kable(
    format = "html", 
    digits = 3,
    col.names = c("Treatment", "DF", "SUM SQ", "Mean SQ", "F", "P"),
    caption = "One-way ANOVA Results"
  )

save_kable(anova_table, file = "aov_table.html") #saving anova table

#which treatment is different?
tukeyHSD_df <- TukeyHSD(aov(log(Seedling_Ht_cm) ~ Treatment, data = alive_height))
#open space differs!

tukey_table <- tidy(tukeyHSD_df) |> 
  kable(
    format = "html", 
    digits = 3,
    col.names = c("Term", "Treatment", "null", "Estimate", "conf.low", "conf.high", "adj.p.value"),
    caption = "TukeyHSD Results"
  )

save_kable(tukey_table, file = "tukey_table.html") #saving tukey table


## -----------------------------------------------------------------------------------------------
moist_wanted <- moist_wanted |> 
mutate(Date = if_else(Date == as.Date("2026-10-21"), #changed to correct date
                          as.Date("2026-10-15"), 
                          Date))

moist_wanted <- moist_wanted |> 
  rename(Treatment = treatment) #renaming col 

#creating colomn with mean soil moisture
moist_wanted <- moist_wanted |> 
  mutate(across(c(VWC1_perc, VWC2_perc, VWC3_perc), as.numeric)) |> #converting chrtr to #numeric in order to add and get mean
  mutate(mean_moist = (rowSums(across(c(VWC1_perc, VWC2_perc, VWC3_perc))))/3) |> #calc mean
  select(Treatment, Date, Block, mean_moist) #issue, we have multiple means for the same treatment and block, we need to take the average of those or remove wonky ones

moist_wanted <- moist_wanted |> 
  filter(mean_moist > 0.0) #removing wonky 0 moisture value since it is the same of two treatment/block, duplicate recording

dt_blk_2 <- moist_wanted |> 
  filter((Treatment == "DT" & Block == "002") | (Treatment == "AC" & Block == "008")) |>  #isolating weird duplicate rows
  group_by(Treatment, Date, Block)  |> 
  summarize(mean_moist = mean(mean_moist)) #now have mean of duplicates

#filtering out weird duplicates from moist_wanted
moist_wanted <- moist_wanted |> 
  filter(!(Treatment == "DT" & Block == "002")) #getting rid of duplicates

moist_wanted <- moist_wanted |> 
  filter(!(Treatment == "AC" & Block == "008")) #getting rid of duplicates

#adding in correct mean data (dt_blk_2)
moist_wanted <- rbind(moist_wanted, dt_blk_2)

moist_ht_df <- full_join(moist_wanted, alive_height, by = join_by("Block", "Treatment")) #joining height and moisture dfs  

moist_ht_df <- moist_ht_df |> 
  select(Treatment, Block, Seedling_Ht_cm, mean_moist, Date.x) |> 
  drop_na() #got rid of any NA values within height OR moisture

moist_ht_bef <- moist_ht_df |> 
  filter(Date.x == as.Date("2026-10-08")) |> #filtering for dates before the rain event
  select(Date.x, Treatment, Block, mean_moist, Seedling_Ht_cm) 

moist_ht_aft <- moist_ht_df |> 
  filter(Date.x == as.Date("2026-10-15")) |> #filtering for dates after the rain event
  select(Date.x, Treatment, Block, mean_moist, Seedling_Ht_cm) 

mean(moist_ht_bef$mean_moist) #finding mean moisture before rain
mean(moist_ht_aft$mean_moist)#finding mean moisture after rain

#linear model, height explained by moisture before rain
moist_ht_bef.lm <- lm((Seedling_Ht_cm) ~ mean_moist, data = moist_ht_bef)
moist_ht_bef.lm
summary(moist_ht_bef.lm)

#linear model, height explained by moisture after rain
moist_ht_aft.lm <- lm((Seedling_Ht_cm) ~ mean_moist, data = moist_ht_aft)
moist_ht_aft.lm
summary(moist_ht_aft.lm)


## -----------------------------------------------------------------------------------------------
before_moisture <- ggplot(moist_ht_bef) + 
  aes(x = mean_moist, y = Seedling_Ht_cm) +
  geom_point() + 
  geom_smooth(method = "lm", linetype = "dashed", se = FALSE) + 
  xlab(label = "Mean Volumetric Water Content (%)") + 
  ylab(label = "Seedling Height (cm)") + 
  annotate("text", x = 2.11, y = 54, label = "R-squared = 0.039") +
  annotate("text", x = 2.11, y = 52, label = "p-value = 0.178") +
  annotate("text", x = 2.11, y = 56, label = "Seedling Height (cm) = -3.5x + 22.5") 
plot(before_moisture)

after_moisture <- ggplot(moist_ht_aft) + 
  aes(x = mean_moist, y = Seedling_Ht_cm) +
  geom_point() + 
  geom_smooth(method = "lm", linetype = "dashed", se = FALSE) + 
  xlab(label = "Mean Volumetric Water Content (%)") + 
  ylab(label = "Seedling Height (cm)") + 
  annotate("text", x = 13, y = 55, label = "R-squared = 0.079") +
  annotate("text", x = 13, y = 53, label = "p-value = 0.07") +
  annotate("text", x = 13, y = 57, label = "Seedling Height (cm) = 0.9x + 5.17") 

plot(after_moisture) 


## -----------------------------------------------------------------------------------------------
citation()


## -----------------------------------------------------------------------------------------------
knitr::purl("oak_analysis.qmd")

