args <- commandArgs(TRUE)
stopifnot(length(args)==2, !file.exists(args[2]))
z <- read.csv(args[1])
stopifnot(nrow(z)==16, all(is.finite(z$time_sec)), all(z$time_sec>0))
code <- function(column, choices) {
  stopifnot(setequal(column,choices))
  ifelse(column==choices[2],1,-1)
}
design <- data.frame(temp=code(z$liquid_temp,c("Cold","RoomTemp")),
                     product=code(z$tablet_brand,c("AS","Equate")),
                     water=code(z$liquid_type,c("DeerPark","PureLife")),
                     form=code(z$tablet_size,c("TwoHalves","Whole")))
stopifnot(!anyDuplicated(design))
X <- model.matrix(~temp*product+water+form,design)
stopifnot(all(crossprod(X)==16*diag(6)))
y <- z$time_sec
# Sufficient statistics plus the two reported confirmation times.
s <- list(beta=unname(drop(crossprod(X,y))/16), ss=sum(y^2), checks=c(44.72,53.99))
dput(s,file=args[2],control="all")
