source("analysis.R")
s <- dget("summary.R")
z <- fit_cells(s)
stopifnot(abs(z$seconds[4]-50.53)<.01, abs(z$lower[4]-33.88)<.02,
          abs(z$upper[4]-67.18)<.02, all(s$checks>z$lower[4] & s$checks<z$upper[4]))
# Independently check against a direct fit on a known orthogonal example.
x <- expand.grid(temp=c(-1,1),product=c(-1,1),water=c(-1,1),form=c(-1,1))
X <- model.matrix(~temp*product+water+form,x)
y <- drop(X%*%c(75,-7,-4,1,2,3)) + x$form*x$water
a <- list(beta=drop(crossprod(X,y))/16,ss=sum(y^2))
for(adjust in c(FALSE,TRUE)){
  model <- if(adjust) lm(y~temp*product+water+form,x) else lm(y~temp*product,x)
  p <- predict(model,x[13:16,],interval="prediction")
  stopifnot(max(abs(p-as.matrix(fit_cells(a,adjust)[,3:5]))) < 1e-8)
}
cat("Orthogonality example, predictions and confirmation checks passed.\n")
