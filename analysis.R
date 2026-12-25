fit_cells <- function(s,adjust=FALSE) {
  # Order is intercept, temperature, product, water, form, temperature by product.
  grid <- expand.grid(temp=c(-1,1),product=c(-1,1))
  X <- model.matrix(~temp*product+water+form,transform(grid,water=1,form=1))
  use <- if(adjust) 1:6 else c(1,2,3,6)
  b <- s$beta[use]
  df <- 16-length(use)
  mse <- (s$ss-16*sum(b*b))/df
  stopifnot(mse>=0)
  prediction <- drop(X[,use] %*% b)
  width <- qt(.975,df)*sqrt(mse*(1+length(use)/16))
  data.frame(water_temp=rep(c("Cold","Room"),2), product=rep(c("A","B"),each=2),
             seconds=prediction, lower=prediction-width, upper=prediction+width)
}
