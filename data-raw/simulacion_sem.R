# Simulación que valida ajustar_sem(): cobertura de los intervalos y rechazo de la ji cuadrada
suppressMessages({library(encuestasMX);library(lavaan);library(survey);library(parallel)})
H<-20;it<-paste0("x",1:5);mod<-paste("f=~",paste(it,collapse="+"));lam<-c(.8,.7,.6,.7,.5)
set.seed(99); z<-qnorm((1:H-.5)/H); z<-z/sqrt(mean(z^2)); SF<-z; SI<-matrix(0,H,5)   # efectos fijos de estrato
Nh<-rep(1,H); mh<-ifelse(Nh==1,6,6)
gen<-function(G,m,frac=1){ st<-rep(1:H,each=G*m);cl<-rep(1:(H*G),each=m);n<-H*G*m
 eta<-sqrt(.35)*SF[st]+sqrt(.2)*rnorm(H*G)[cl]+sqrt(.45)*rnorm(n)
 d<-data.frame(cl,st,w=Nh[st]*exp(rnorm(H*G,0,.3))[cl])
 for(j in 1:5){r<-1-lam[j]^2; y<-lam[j]*eta+sqrt(r)*(sqrt(.35)*rnorm(H*G)[cl]+sqrt(.65)*rnorm(n)); d[[it[j]]]<-findInterval(y,c(-.6,.4,1.3))+1}
 d}
big<-gen(3000,10); V<-lavCor(transform(big,w=Nh[st]),ordered=it,sampling.weights="w",output="fit",se="none",test="none"); pop<-cfa(mod,transform(big,w=Nh[st]),ordered=it,sampling.weights="w",se="none"); tru<-subset(standardizedSolution(pop,se=FALSE),op=="=~")$est.std; print(round(tru,3)); print(fitMeasures(pop,c("srmr","chisq")))
one<-function(i){set.seed(1000+i);d<-gen(6,10);s<-svydesign(~cl,strata=~st,weights=~w,data=d)
 f<-list(sinpeso=cfa(mod,d,ordered=it),peso=cfa(mod,d,ordered=it,sampling.weights="w"),upm=cfa(mod,d,ordered=it,sampling.weights="w",cluster="cl"),completo=ajustar_sem(s,mod,TRUE,mensajes=FALSE))
 t(sapply(f,function(x){a<-subset(standardizedSolution(x),op=="=~");c(a$est.std,a$se,fitMeasures(x,c("pvalue.scaled","cfi.scaled","rmsea.scaled")))}))}
R<-mclapply(1:600,function(i)tryCatch(suppressWarnings(one(i)),error=function(e)conditionMessage(e)),mc.cores=2)
ok<-sapply(R,is.matrix);print(table(ok));if(any(!ok))print(unlist(R[!ok])[1:3]);A<-simplify2array(R[ok])
for(k in dimnames(A)[[1]]){E<-A[k,1:5,];S<-A[k,6:10,];cat(sprintf("%-9s cobertura %.3f  ee/desv %.3f  sesgo %.3f  rechaza %.3f  cfi %.4f\n",k,mean(abs(E-tru)<1.96*S),mean(rowMeans(S)/apply(E,1,sd)),mean(rowMeans(E)-tru),mean(A[k,11,]<.05),mean(A[k,12,])))}
