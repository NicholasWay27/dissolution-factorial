source("analysis.R")
source("figure.R")
s <- dget("summary.R")
base <- fit_cells(s)
extended <- fit_cells(s,TRUE)
stopifnot(which.min(base$seconds)==4)
report <- function(x) capture.output(print(x,digits=7,row.names=FALSE))
writeLines(c("# Predicted seconds and 95% prediction limits","", "```", "Reduced",
             report(base),"Sensitivity with water and form retained",report(extended),
             "Confirmation times",paste(s$checks,collapse=", "), "```"), "results.md")
chart("Temperature changes the size of the product gap",
      "Predicted dissolution time in seconds at four settings", {
  y <- function(v) 355-(v-40)*2.6
  for(v in seq(40,120,20)){
    seg(120,y(v),824,y(v))
    lab(95,y(v)+6,v,17,grey,"end")
  }
  for(i in 1:2){
    pair <- base$seconds[(2*i-1):(2*i)]
    color <- c(rust,teal)[i]
    seg(235,y(pair[1]),675,y(pair[2]),color,4)
    for(j in 1:2){
      x <- c(235,675)[j]
      dot(x,y(pair[j]),color,9)
      lab(x+c(-18,18)[j],y(pair[j])+6,sprintf("%s  %.2f",c("A","B")[i],pair[j]),
          19,color,c("end","start")[j],TRUE)
    }
  }
  lab(235,387,"Cold",18,ink,"middle",TRUE)
  lab(675,387,"Room temperature",18,ink,"middle",TRUE)
}, "Each point averages four combinations of water source and tablet form. Confirmation runs are excluded.")
