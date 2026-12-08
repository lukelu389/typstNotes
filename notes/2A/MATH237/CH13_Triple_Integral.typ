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

$integral.triple_D (x+z/3) dif V$ where $D$ is the region bounded by the planes $cases(z=0, z=3, y=2x, y=2x-2, y=0, y=4)$

  $D_(x y) ==> cases(y=2x, y=2x-2, y=0, y=4)$ #image("../../../pictures/yr2/cal3ch13_1.png", width:4cm)

  We want to map this parallelogram to a rectangle, $0<=u<=1, 0<=v<=1, 0<=w<=1$,

  $u = y/4, v = z/3, w = x-y/2$

  $pdv((u, v, w), (x, y, z)) = "det"mat(0, 1/4, 0; 0, 0, 1/3; 1, -1/2, 0) = 1/12$

  $integral.triple_D x+z/3 dif V = |12|integral_0^1 integral_0^1 integral_0^1 w+2u +v dif u dif v dif w = 12integral_0^1 integral_0^1 1+w+v dif v dif w = 12 integral_0^1 3/2+w dif w = 12 dot 2 = 24 $

#defn[*Spherical Coordinates*

Consider a point $p$ in $RR^3$.

Let $0<= theta<=2pi$ be the polar angle for $p'$(projection of $p$ on $x y$-plane).

Let $0<=phi<=pi$ be the azimuthal angle of $p$ (on $y z$-plane)

Then $cases(x = rho sin phi cos theta, y = rho sin phi sin theta, z = rho cos phi) <==> cases(rho = sqrt(x^2+y^2+z^2), cos phi = z/rho, tan theta = y/x)$ and the Jacobian $pdv((x, y, z), (rho, theta, phi)) = rho^2 sin phi$

We obtain:
$ integral.triple_D_(x y z) f(x, y, z) dif V = integral.triple_D_(rho theta phi) f(rho sin phi cos theta, rho sin phi sin theta, rho cos phi) (rho^2 sin phi) dif rho dif phi dif theta $
]

Example:

Set up an equation for the volume of the sphere $x^2+y^2+z^2 <= R^2$

  $integral.triple_D dif V = integral.double_D_(x y)integral_(-sqrt(R^2-x^2-y^2))^(sqrt(R^2-x^2-y^2)) dif z dif A = integral_(-R)^R integral_(-sqrt(R^2-x^2))^(sqrt(R^2-x^2))integral_(-sqrt(R^2-x^2-y^2))^(sqrt(R^2-x^2-y^2)) dif z dif y dif x$

  $integral.triple_D_(x y z) dif V = integral_0^(2pi) integral_0^pi integral_0^R rho^2 sin phi dif rho dif phi dif theta $

#defn[*Cylindrical Coordinates* \ 
We can extend polar coordinates to $RR^3$ by adding $z$.

$cases(x = r cos theta, y =r sin theta, z = z) <==> cases(r = sqrt(x^2+y^2), tan theta = y/x)$ and the Jacobian $pdv((x, y, z), (r, theta, z)) = r$

And the integral resambles the Spherical Coordinates
]

Examples:

1. Find the volume of the cylinder with base $x^2+y^2=2$ and $z = 3$

  Let $cases(r = sqrt(x^2+y^2), x = r cos theta, y = r sin theta) "for "0<=theta<=2pi, 0<=r<=2, 0
  <=z<=3$

  $V = integral_0^(2pi) integral_0^2 integral_0^3 r dif z dif r dif theta = 12pi$

2. Find volume bounded by $cases(z=0, x^2+y^2=1, x+y+z=3)$

  (Note that in 3D, $x^2+y^2=1$ is a cylinder)

  Let $cases(r = sqrt(x^2+y^2), tan theta = y/x)$ for $0<=theta <=2pi, 0<=r<=1, 0<=z<=3-r cos theta-r sin theta$

  $V = integral.triple_D dif V  = integral_0^(2pi) integral_0^1 integral_0^(3-r cos theta- r sin theta) r dif z dif r dif theta = 3pi$

3. Evaluate $integral.triple_D 3z dif V, D$ is the region above the $x y$-plane bound by $cases(x^2+y^2+z^2=1, z = sqrt(x^2+y^2))$

  Spherical Coordinates

  $cases(x^2+y^2+z^2=1, z = sqrt(x^2+y^2)) ==> cases(rho = 1, tan phi = 1, phi = pi/4)$

  $V = integral.triple_D 3z dif V = integral_0^(2pi) integral_0^(pi/4) integral_0^1 3 rho cos phi rho^2 sin phi dif r dif phi dif theta = 3/8 pi$

  Cylindrical Coordinates

  $2r^2=1 ==> r=1/sqrt(2)$

  $cases(r = sqrt(x^2+y^2), theta = tan y/x)$ for $0<=theta<=2pi, 0<=r<=1/sqrt(2), r<=z<=sqrt(1-r^2)$



  $V = integral.triple_D 3z dif V = integral_0^(2pi) integral_0^(1/sqrt(2)) integral_r^sqrt(1-r^2) 3 z r dif z dif r dif theta = 3/8 pi$

4. Volume bounded by $cases(x^2+y^2+z^2=50, x^2+y^2=25)$

  Notice that the volume can be obtained by the difference of the volume

  $V_c = integral_0^(2pi) integral_0^5 integral_(-sqrt(50-r^2))^sqrt(50-r^2) r dif z dif r dif theta $

  $4/3 pi (sqrt(50))^3 - V_c = 4/3 pi dot 25^(3/2)$
  
