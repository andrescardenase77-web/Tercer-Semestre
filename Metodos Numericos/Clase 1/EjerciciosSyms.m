syms x
f=(x^3-x) / (x^2-1)
f=simplify(f)
y=diff(x)
subs(f,2)

%syms x
g=log(x)+1/x
y=int(g,x)
v=int(g,x,1,exp(1));
double(v)
g=diff(y)

%syms x
P=x^5-3*x^4-23*x^3+51*x^2+94*x-120
solve(P,x)
Q=factor(P)
R=P/(x-1)
R=simplify(R)