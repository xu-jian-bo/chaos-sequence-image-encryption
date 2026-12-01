function dxdt=chd(t,x)
global a b c d r
a=35; b=3; c=12; d=7; r=0.58;
dxdt=[a*x(2,:)-a*x(1,:)+x(4,:)
d*x(1,:)+c*x(2,:)-x(1,:)*x(3,:)
x(1,:)*x(2,:)-b*x(3,:)
x(2,:)*x(3,:)+r*x(4,:)
];
