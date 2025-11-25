# clearing workspace
rm(list = ls())

#loading data (compare 231116_Collect_Steam_Data.R)
load("01_data/top100.RData")
load("01_data/gamedetails.RData")
load("01_data/gamereviews.RData")
load("01_data/revsummary.RData")

gameid = 204360

names(details)

#extracting information about the game

game.name = details$name

game.topic = details$about_the_game

game.developer = details$developers

game.is.free = details$is_free

game.price = details$price_overview$final_formatted

game.required.age = details$required_age

game.release.date = details$release_date[[2]]

game.genre = details$genres$description

game.number.owners = top100[top100$appid==gameid,"owners"]

game.supported.languagues = details$supported_languages

game.website = details$website

# extracting information about reviews about the game

total.number.reviews = rev.summary[1,"total_reviews"]
number.positive.reviews = rev.summary[1,"total_positive"]
percentage.positive.reviews = as.integer(rev.summary[1,"total_positive"])/as.integer(rev.summary[1,"total_reviews"])*100

names(game.rev)
number.collected.reviews = nrow(game.rev)

#dates when last / first review was written
date.last.review = max(game.rev$timestamp_created)
date.first.review = min(game.rev$timestamp_created)

#how long authors have played the game in total
min.total.playtime.author = min(game.rev[,"author.playtime_forever"])
max.total.playtime.author = max(game.rev[,"author.playtime_forever"])
mean.total.playtime.author = mean(game.rev[,"author.playtime_forever"])

#how long authors had played the game when review written
min.playtime.author.at.review = min(game.rev[,"author.playtime_at_review"])
max.playtime.author.at.review = max(game.rev[,"author.playtime_at_review"])
mean.playtime.author.at.review = mean(game.rev[,"author.playtime_at_review"])

number.reviews.during.early.access = length(which(game.rev$written_during_early_access))

#plotting number reviews per day separated for positive and negative reviews

#+converting POSIXct time format (YYYY-MM-DD HH:MM:SS) to Date format (YYYY-MM-DD)
#+to later group reviews by the respective day
tz = attr(game.rev$timestamp_created, "tzone")
game.rev$day_created = as.Date(game.rev$timestamp_created, "%Y-%m-%d %H:%M:%S", tz = tz)

#+adding columns to data frame containing either TRUE or FALSE to state if review
#+was positive or negative
game.rev$positive_review = game.rev$voted_up
game.rev$negative_review = !game.rev$voted_up

#+aggregating number of positive and negative reviews by the respective date they
#+were created
reviews.per.day = aggregate(game.rev[,c("positive_review", "negative_review")], 
                            by = list(game.rev$day_created), FUN=sum)

#creating proper date axis
dates <- reviews.per.day$Group.1
y <- as.numeric(format(dates,"%Y"))
c <- y[2:length(y)] - y[1:(length(y)-1)] 
newyear <- which(c!=0) 
lab <- unique(y) 
tickat <- c(1,newyear+0.5,length(y)) 
labat <- (tickat[2:length(tickat)] - tickat[1:(length(tickat)-1)])/2 -1 + tickat[1:(length(tickat)-1)]


#creating the plot using the review numbers aggregated by date of creation

pdf("03_report/graphs/review_number_per_day.pdf")

matplot(reviews.per.day[,2:3], type = "l", 
        col = c("black", "red") ,
        lty = 1,
        lwd = 1,
        xlab = "",
        ylab = "",
        axes = FALSE,
        ylim = c(0, max(reviews.per.day[,2:3])+20))

#adjusting y axis 
axis(2)
mtext("Number Reviews", side = 2, cex = 1.1, line=2.5)

#adjusting x axis  
axis(1, label = lab, at=labat, tick=FALSE) 
axis(1, at = tickat, label = FALSE) 
mtext("Date", side = 1, cex = 1.1, line=2.5)

#adding legend
legend("topleft", inset=.02, legend=c("positive", "negative"), 
       col=c("black", "red"), 
       lty=1, lwd=2, cex=0.75, 
       bty = "n")
box()

dev.off()
