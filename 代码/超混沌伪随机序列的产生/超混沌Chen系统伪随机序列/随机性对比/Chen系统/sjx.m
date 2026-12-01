y0=[-4 -3 5];
x0=0; %起始时间点
xf=200;%终止时间点
[t,ym]=ode45('chd',x0:0.001:xf,y0);
%生成三组序列
x = ym(:,1);
y = ym(:,2);
z = ym(:,3);

%混沌吸引子图
subplot(221)
plot(x,y);
grid on
xlabel('x');ylabel('y');
subplot(222)
plot(x,z);
grid on
xlabel('x');ylabel('z');
subplot(223)
plot(y,z);
grid on
xlabel('y');ylabel('z');
subplot(224)
plot3(x,y,z);
grid on
xlabel('x');ylabel('y');zlabel('z');