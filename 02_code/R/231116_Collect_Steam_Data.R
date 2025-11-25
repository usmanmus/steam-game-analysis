# installing necessary packages:
# install.packages("lubridate")
# install.packages("jsonlite")
# install.packages("httr")

# loading necessary packages
library(lubridate)
library(httr)
library(jsonlite)

# clearing workspace
rm(list = ls())



#_______________________________________________________________________________
# collecting data about the top 100 games on Steam using the SteamSpy API
#_______________________________________________________________________________


#+ using GET() function of httr package to request the data about the top 100 
#+ games;output is a list containing meta data of the request and the actual 
#+ requested data in element "content" (raw data: binary UTF-8-encoded)
top100.request = GET(url = "https://steamspy.com/api.php?request=top100forever")

#+ converting the raw data of the element "content" to characters using content() 
#+ function of httr; output is a single character string (JSON format)
top100.raw = content(top100.request, as ="text", encoding = "UTF-8")

#+ converting the JSON character string into a list where each element is another
#+ list containing the information of a single game
top100.list = fromJSON(top100.raw)

#+ converting the list containing list top100.list to a data frame where each row
#+ represents a single game and each column a single feature
top100.list1 = lapply(top100.list, as.data.frame)
top100 = do.call("rbind", top100.list1)

#+ changing values stored in price, initialprice and discount column to numeric 
#+ values and transforming current US price and initial US price from cent to $
top100$price = as.numeric(top100$price)
top100$initialprice = as.numeric(top100$initialprice)
top100$discount = as.numeric(top100$discount)

top100$price = top100$price*0.01
top100$initialprice = top100$initialprice*0.01

#+ saving the top100 data frame
save(top100, file = "01_data/top100.RData")



#_______________________________________________________________________________
# downloading details of my assigned game via the Steam Web API
#_______________________________________________________________________________

gameid = 204360

# compare 2.1: requesting details, conversion into JSON, conversion into list 
details.request = GET("http://store.steampowered.com/api/appdetails/?appids=204360")
details.raw = content(details.request, as ="text", encoding = "UTF-8")
details.list = fromJSON(details.raw)

# accessing actual data 
details = details.list[[1]]$data

#+ saving the details list
save(details, file = "01_data/gamedetails.RData")

#_______________________________________________________________________________
# Using 231030_SK_Collect_Steam_Reviews.R to collect the most recent user 
# reviews for my assigned game
#_______________________________________________________________________________

source("02_code/R/231030_SK_Collect_Steam_Reviews.R")

#_______________________________________________________________________________
# saving the resulting data frame
#_______________________________________________________________________________

save(game.rev, file = "01_data/gamereviews.RData")

#_______________________________________________________________________________
# requesting a summary of all user reviews for my assigned game
#_______________________________________________________________________________

#+ compare 2.1: requesting details, conversion into JSON, conversion into list and
#+ extracting review summary into a matrix
rev.request = GET(url = paste0(rev.url1, gameid, "?json=1&filter=recent&num_per_page=100&purchase_type=all&cursor=*"))
reviews.raw = content(rev.request, as = "text", encoding = "UTF-8")
reviews.list = fromJSON(reviews.raw)
rev.summary = do.call("cbind", reviews.list$query_summary)

#_______________________________________________________________________________
# saving the resulting matrix
#_______________________________________________________________________________

save(rev.summary, file = "01_data/revsummary.RData")


