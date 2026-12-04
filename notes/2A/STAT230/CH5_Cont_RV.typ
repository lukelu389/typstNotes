#import "../../../preamble.typ": *
#import "@preview/combo:0.1.0"
#show: conf


#let Title = "CH 5 - Continuous Random Variable"
#set-title(Title)
#meta(title: Title, author: "Luke Lu")
== 5.1 PDF and CDF
A continuous variable $X$ has uncountable range.

$F(x) = P(X<=x) space forall x in RR$ and non-decreasing

Since the probability $f(x) = 0, F(x)$  is continuous.

Anything measured on a continuous scale can be modeled into a continuous random variable.

$lim_(Delta x->0) P(x-Delta x <= X<=x) = lim_(Delta x ->0) (F(x) - F(x-Delta x))$

#defn[*Probability Density Function* \ 

PDF of a continuous random variable is $f(x)>0, integral_(-oo)^oo f(x) dif x = 1, space forall x in RR$

Resulting $f(x) = F'(x)$

For $x in (a, b), integral_a^b f(x) dif x = 1$
]

Remember that $f(x)!= P(X=x)$, it is the relative likelihood of $X$ being near $X$

*Properties of $F(x)$*

- $P(a<= X<=b) = P(a<X<b) = P(a<=X<b) = P(a<X<=b)$

- $P(a<X<=b) = integral_a^b f(x) dif x=F(b)-F(a)$

- $F(x) = integral_(-oo)^x f(x) dif x$


#defn[*Percentile* \ 

For $p in (0, 1)$, then $100p$-th percentile is the value $x_p$ s.t. $P(X<=x_p) = p$. 

In particular, $x_0.5$ is the median which is the 2nd quartile
]

== 5.2 Function of Random Variable

#thm[*Proposition* \
If $Y = g(X)$, we want the cdf and pdf of $Y$

- Range $Y$ is $g(X)$ for $g(X)$ being 1-to-1 only
- $F_Y (y) =P(Y<=y) =P(g(X)<Y)$
- $f_Y (y) = F'_Y (y) = f_X (g^(-1)(y)) |dif/(dif y) g^(-1)(y)|$ for 1-to-1 functions
]
Example:

Let $F(x)=cases(x/4 "for" 0<=x<=4, 0 "for" x <0, 1 "for" x>4), f(x) = cases(1/4 "for" 0<=x<=4, 0 "otherwise")$

Let $Y = 1/X$, the pdf of $Y$

$F_Y (y) = P(Y<=y) = P(1/X <=y) = P(X>=1/y)  =1-F_X (1/y)$

$F_Y (y) = 1-1/(4y), f_Y (y) = 1/(4y^2), y in (1/4, oo)$

== 5.3 Expectation and Variance

Let $X$ be a continuous random variable with pdf $f(x)$ and cdf $F(x)$.

The *Expectation* (or *mean*) of $X$ is defined as:

$ E[X] = mu =integral_(-oo)^(oo) x f(x) dif x $

and also $ E[g(X)] = integral_(-oo)^(oo) g(x) f(x) dif x $

The *variance* of $X$ is defined as:

$"Var"(X) = E[X^2] - (E[X])^2 = integral_(-oo)^(oo) x^2 f(x) dif x - (E[X])^2$

The *moment generating function* of $X$ is defined as:

$ M_X (t) = E[e^(t X)] = integral_(-oo)^(oo) e^(t x) f_X (x) dif x $ if exists around $t=0$

$ E[X^n] = integral_(-oo)^(oo) x^n f(x) dif x $

Example:

Suppose person leaves $X$ minutes before class where $f(x)= cases(0.04(5- |x-20|) "if" 15<=x<=25, 0 "otherwise")$

$F(x) = integral_(-oo)^x f(t) dif t = cases(0 "if" x<15, 0.02(x-15)^2 "if" 15<=x<=20, 1-0.02(25-x)^2  "if" 20<x<=25, 1 "if" x>25)$

$E[X] = integral_(-oo)^(oo) x f(x) dif x = cases(20 "if" x<15, 0.04(x-15)^3/3 "if" 15<=x<=20, 0.04(5-(25-x))^3/3 + 0.04(5) "if" 20<x<=25, 25 "if" x>25)$

$"Var"(X) = E[X^2] - (E[X])^2 = integral_(-oo)^(oo) x^2 f(x) dif x - (E[X])^2 = cases(0 "if" x<15, 0.04(x-15)^4/4 "if" 15<=x<=20, 0.04(5-(25-x))^4/4 + 0.04(5) "if" 20<x<=25, 0 "if" x>25)$

$sigma(X) = cases(0 "if" x<15, 0.04(x-15)^2 "if" 15<=x<=20, 0.04(5-(25-x))^2 + 0.04(5) "if" 20<x<=25, 0 "if" x>25)$

#align(center)[#image("../../../pictures/yr2/stat230_ch5.png", width:14cm)]
== 5.4 Continuous Distribution

#defn[*Uniform Distribution*

A continuous random variable $X$ is said to have a *uniform distribution* $(X ~ U(a, b))$ on the interval $(a, b)$ if its pdf is given by:
$ f(x, y )=cases( 1/(b-a) "if" a<x<b, 0 "otherwise") $

The cdf is given by:
$ F(x) = cases(0 "if" x<a, (x-a)/(b-a) "if" a<=x<b, 1 "if" x>=b) $

The expectation is given by:
$ E[X] = (a+b)/2 $
The variance is given by:
$ "Var"(X) = (b-a)^2/12 $

The percentile can be obtained by: $ p(b-a)+a $

$ M_X (t) = 1/(b-a)integral_a^b e^(t x) dif x = frac(e^(b t)-e^(a t), b-a)t, t!=0 $
]


#defn[*Exponential Distribution* \ 
Suppose in a poisson process with rate $mu$, let $X$ be the waiting time until we observe an event with range $x in (0, oo)$. Then $X~"Exp"(theta)$ where $theta = 1/mu$

The pdf is given by $ f(x) = cases(1/theta e^(-x/theta) "if" x>0, 0 "otherwise") $

The cdf is given by $ F(x) = P(X<=x) = cases(0 &"if" x<=0, 1-e^(-x/theta) &"if" x>0) $

The expected value $ E[X] = theta $

The variance $ "Var"(X) = theta^2 $

The moment generating function $ M_X (t) = 1/(1-theta t) $

For percentiles, $ F(x_p) = p = 1-e^(-x_p/theta) => x_p=  - theta ln(1-p) $
]

Example of situations:

- distance between flaws
- time between events
- lifetime of objects

Must satisfy the Memoryless property:


It $X~"Exp"(theta)$, then for $a, b >=0$

$ P(X<a+b | X>a) = P(X<b) \ 
 P(X>a+b | X>a) = P(X>b)
 $

#defn[*Normal Distribution* \
Most natural phenomenon follows $X ~ (mu, sigma^2)$:
1. height, weight
2. standard tests
3. measurement errors

PDF:
$ f(x) = 1/(sqrt(2 pi) sigma)e^(-1/2((x-mu)/sigma)^2), forall x in RR $
- Symmetric around $mu$
- Bell-shape curve
- Maximum at $(x, y) = (mu, 1/(sqrt(2 pi)sigma))$



Expectations:
$ E[X] = mu $  

Variance
$ "Var"(X) = sigma^2 $

]
In normal distribution 68% of data are in range $[mu-sigma, mu+sigma]$, 95% in range $[mu-2 sigma, mu+2 sigma]$, 99.73% data in $[mu-3 sigma, mu+3sigma]$

*Standard Normal Distribution*

In some special case $mu = 0, sigma^2 = 1$:

We have $Z ~ N(0, 1)$ as the standard normal random variable

PDF: $ f(z) = 1/(sqrt(2 pi)) e^(-z^2/2), forall z in RR $

MGF: $ M_Z (t) = integral_(-oo)^oo e^(t z) 1/sqrt(2pi)e^(-z^2/2) dif z  = e^(t^2/2) forall, t in RR $

Percentile: $ x_p = sigma z_p + mu $

CDF are hard to obtain, we thus use tables to look for our desired value.

We can find percentiles using the table as well. Look for $p$ in the body of the table and read off the row and the column. Or use the reverse normal table

*Important Transformation*

Let $Z = (X-mu)/sigma$ where $X~N(mu, sigma^2) ==> Z ~N(0, 1)$

$f_Z (z) = f_X (sigma z + mu) |sigma|$

*Linear Combination*

If $X_i ! N_i(mu_i, sigma_i^2)$ is independent, $Y = sum_i^n c_i X_i = z~ N(Sigma c_i mu_i, Sigma  c_i^2 sigma_i^2)$



#thm[*Central Limit Theorem* \

Let $X_1, X_2, ..., X_n$ be independent random variables that all have the same probability distribution, with common $mu<oo$ and common $sigma^2<oo$. Let the sum of these distrbutions be $S_n = sum_i^n X_i$ and the average $overline(X)_i = S_n / n$, then the CDF $ frac(S_n - n mu, sigma sqrt(n)) -> N(0, 1), S_n -> N(n mu, n sigma^2) $
$ lim_(n->oo) P(frac(overline(X)_n-mu, sigma/sqrt(n)) <= z) = lim_(n->oo)P(frac(S_n- n mu, sigma sqrt(n))<=z) = Phi(z) $

For large $n, overline(X)_n~N(mu, sigma^2/n) $

The accuracy of the approximation dependes on

- $n$, the larger the better
- the shape of $X_i$ distributions(the more symmetric, smaller tails, continuous the better)
]

Example:

Let the heights of animals be independent with $mu = 24 "cm", sigma = 1.5"cm"$

What is the probability that the average height of 10 animals is less than 23cm

$P(overline(X) < 23), overline(X) ~ N(24, 1.5^2/10)$ by CLT

$P(frac(overline(X)-24, 1.5/sqrt(10)) < -1/1.5/sqrt(10)) = P(z< -2.11) = P(z>2.11) = 1-F(2.11) approx 1-0.983 = 0.017$

*CLT* can be used on discrete random variables if the distributions are independent.

If the upper bound is sufficiently large, these distributions can be expressed as normal distribution

We can express 
- $"Bin"(n, p) = sum_1^n "Bin"(1, p) ~ N(n p, n p (1-p))$

- $"NB"(k, p) = sum_1^k "Geo"(p) ~ N(k/p (1-p), k/p^2 (1-p))$

- $"Poi"(mu) = sum_i^mu "Poi"(1) ~ N(mu, mu) $

Example:

Let $X$ be number with odd UWID, theoretically, $X ~ "Bin"(93, 0.5)$, be observed $X = 53$.

$P(X>=53) = P(Z>= (53-46.5)/sqrt(23.25)) = 1- 0.912 = 0.088 $, by CLT, $X~N(46.5, 23.25)$

Now we suppose $p$ is unknown, we want find $n$ people independently s.t. we have high confidence on observed proportion is close to the true $p$.

$X/n$ is the observed proportion, $P(|X/n - p| < 0.03) = 0.95$

$P(|X-p n|<0.03 n) = P(|Z| < (0.03n)/(sqrt(p(1-p)n))) = P(|Z|> 0.03 sqrt(n)/sqrt(p(1-p))) >=0.95 = 1-2P(...) ==> 0.03 sqrt(n)/sqrt(p(1-p)) = 1.96, p=1/2("for worst case") ==> n = 1067 $



