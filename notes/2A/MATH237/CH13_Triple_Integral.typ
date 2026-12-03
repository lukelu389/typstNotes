#import "../../../preamble.typ": *
#show: conf
#import "@preview/diverential:0.2.0": *
#import "@preview/physica:0.9.8": *
#let strut(h) = box(height: h, width: 0pt)
#let Title = "CH 13 — Triple Integral"
#set-title(Title)
#meta(title: Title, author: "Luke Lu")

#defn[*Triple Integral* \

Let $D$ be a closed and bounded set in $RR^3$ and $f(x, y, z)$ is bounded by $D$. We defined the *triple integral* as $ integral.triple_D f(x, y, z) dif V= lim_(Delta P->0) sum_(i=0)^oo f(x_i, y_i, z_i) Delta V_i  $
]

*Interpretation of Triple Integral* 

1. Volume

  Let $f(x, y, z) = 1$ for all $x, y, z in D$

  $ V = integral.triple_D  dif V $

2. Mass

  Let $rho(x, y, z)$ denote any density function for all $x, y, z in D$

  $ V = integral.triple_D rho(x,y, z) dif V  $

3. Average Value

  $ f_("avg") = 1/(V(D)) integral.triple_D f(x, y, z) dif V $

*Properties*

The properties of double integral applies same to triple integrals
1. Linearity
2. Basic Inequality
3. Absolute Value Inequality
4. Decomposition

*Iterated Integrals*

Let $D subset.eq RR^3$ define by $z_l (x, y)<=z<= z_u (x, y)$ and $x, y in D_(x y)$ where $z_l, z_u$ are continuous in $D_(x y)$ which is bounded by $RR^2$ and a is a smooth closed curve. $f(x, y, z)$ is continuous on $D$

$ integral.triple_D f(x, y, z) dif V = integral.double_D(x y) integral_(z_l ( x, y))^(z_u (x, y)) f(x, y, z) dif z dif y dif x $

Examples:

1. Let $D_(x y)$ be a region in the $x y$-plane and $z = h(x, y)$ be a surface above. The volume below $z$ to $D_(x y)$ is defined as 

  $integral.double_D(x y) integral_0^(h(x, y)) f(x, y, z) dif z dif y dif x$

2. Set up the triple integral which represents the volume between the surface $z = 2+x^2+y^2$ and the region $D$ bounded by $cases(y = x, y=-x, x=2)$

  $V = integral_0^ 2integral_(-x)^x integral_(0)^(2+x^2+y^2)  dif z dif y dif x $

3. Set up a triple integral which represents the volume of the tetrahedron bound by the planes $cases(x=0, y=0, z=0)$ and $x+y+z=1$

  

  $V = integral.triple_D dif V$

  $(x, y) in D_(x y): z = 1-x-y ==> V = integral.double_D(x y) integral_0^(1-x-y) dif z dif A$

  $D_(x y)$ bounded by $y=1-x, x=1, y=1$

  $V = integral_0^1 integral_0^(1-x) integral_0^(1-x-y) dif z dif y dif x = 1/6$

4. Evaluate $integral.triple_(D) sqrt(3x^2+3y^2)dif V$ where $D$ is the region bounded by the surfaces $cases(z=2x^2+2y^2, z=8)$

  $V = integral.double_D_(x y) integral_(2x^2+2y^2)^8 sqrt(3x^2+3y^2) dif z dif A = integral.double_D_(x y) eval(sqrt(3x^2+3y^2) z, 2x^2+2y^2, upper:8) dif A = \ integral.double_D_(x y) (8-2x^2-2y^2)sqrt(3x^2+3y^2) dif A$
  
  $D_(x y)$ is bounded by $x^2+y^2=4$, we convert to polar coordinates, 
  
  let $r = sqrt(x^2 +y^2), (8-2x^2-2y^2) = 8-2r^2 $ 

  $==> integral_0^(2pi) integral_0^2 (8-r^2)sqrt(3)r dot r dif r dif theta = frac(256 sqrt(3)pi,15)$


*Note*, in example 4, the technique is called *cylindrical coordinates*,  transforming the triple integral to polar form.

#thm[*Change of Variables* \ 

Let $D_(x y z), D_(u v w)$ be two closed bounded sets and let $cases(x = g(u, v, w), y=h(u, v, w), z=k(u, v, w))$ be a one-to-one mapping of $D_(u v w)$ onto $D_(x y z)$ with $g, h, k in C^1$ and $pdv((x, y, z), (u, v, w))!=0$ on $D_(u v w)$.

 If $f(x, y, z)$ is continuous on $D_(x y z)$:

$ integral.triple_D_(x y z) f(x, y, z) dif V = integral.triple_D_(u v w) f(g(u, v, w), h(u, v, w), k(u, v, w)) abs(pdv((x, y, z), (u, v, w))) dif V $

*Note*: If $F(x, y, z)$ is continous, and $pdv((x, y, z), (u, v, w)) !=0 ==>pdv((x, y, z), (u, v, w)) = 1/(dv((u, v, w), (x, y, z)))$
]

Example:

1. $integral.triple_D (x+z/3) dif V$ where $D$ is the region bounded by the planes $cases(z=0, z=3, y=2x, y=2x-2, y=0, y=4)$

  $D_(x y) ==> cases(y=2x, y=2x-2, y=0, y=4)$ #image("../../../pictures/yr2/cal3ch13_1.png", width:4cm)

  We want to map this parallelogram to a rectangle, $0<=u<=1, 0<=v<=1, 0<=w<=1$,

  $u = y/4, v = z/3, w = x-y/2$
