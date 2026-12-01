y0=[-4 -3 5 -6];
x0=0; %起始时间点
xf=200;%终止时间点
[t,ym]=ode45('chd',x0:0.001:xf,y0);
%生成四组序列
x = ym(:,1);
y = ym(:,2);
z = ym(:,3);
w = ym(:,4);
plot(t,x);


%改变微小初值
yy0=[-4.001 -3 5 -6];
xx0=0; %起始时间点
xxf=200;%终止时间点
[t,yym]=ode45('chd',xx0:0.001:xxf,yy0);
%生成四组序列
xx = yym(:,1);
yy = yym(:,2);
zz = yym(:,3);
ww = yym(:,4);
plot(t,xx);

%画出序列差值图
plot(t,x-xx)
