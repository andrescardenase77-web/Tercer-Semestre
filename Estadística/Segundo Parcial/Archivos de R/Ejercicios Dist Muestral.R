### EJERCICIOS DISTRIBUCIONES MUESTRALES

# EJERCICIO 8.26
mu = 3.2
sigma = 1.6
n = 64

mu.est = mu
sigma.est = sigma/sqrt(n)

curve(dnorm(x, mu.est, sigma.est), 2.5, 4)

pnorm(2.7, mu.est, sigma.est) #literal a.
1 - pnorm(3.5, mu.est, sigma.est)#literal b.
pnorm(3.4, mu.est, sigma.est) - pnorm(3.2, mu.est, sigma.est)#literal c.

# EJERCICIO 8.43
sigma2 = 6
n = 25
#literal a
s2 = 9.1

est.chi = (n-1)*s2 /sigma2
est.chi

curve(dchisq(x, n-1), 0, 100)

1 - pchisq(est.chi, n-1)

#literal b
s2.1 = 3.462
s2.2 = 10.745

est.chi.1 = (n-1)*s2.1 /sigma2
est.chi.2 = (n-1)*s2.2 /sigma2
est.chi.1
est.chi.2

curve(dchisq(x, n-1), 0, 100)
abline(v=c(est.chi.1,est.chi.2), col=2 )
pchisq(est.chi.2, n-1) - pchisq(est.chi.1, n-1)
