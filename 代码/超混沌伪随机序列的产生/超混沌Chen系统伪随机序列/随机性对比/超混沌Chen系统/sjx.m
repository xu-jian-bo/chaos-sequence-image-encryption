y0=[-4 -3 5 -6];
x0=0; %起始时间点
xf=200;%终止时间点
[t,ym]=ode45('chd',x0:0.001:xf,y0);
%生成四组序列
x = ym(:,1);
y = ym(:,2);
z = ym(:,3);
w = ym(:,4);

%平面混沌吸引子图
subplot(231)
plot(x,y);
grid on
xlabel('x');ylabel('y');
subplot(232)
plot(x,z);
grid on
xlabel('x');ylabel('z');
subplot(233)
plot(x,w);
grid on
xlabel('x');ylabel('w');
subplot(234)
plot(y,z);
grid on
xlabel('y');ylabel('z');
subplot(235)
plot(y,w);
grid on
xlabel('y');ylabel('w');
subplot(236)
plot(z,w);
grid on
xlabel('z');ylabel('w');

%立体混沌吸引子图
subplot(221)
plot3(x,y,z)
grid on
xlabel('x');ylabel('y');zlabel('z');
subplot(222)
plot3(x,y,w)
grid on
xlabel('x');ylabel('y');zlabel('w');
subplot(223)
plot3(x,z,w)
grid on
xlabel('x');ylabel('z');zlabel('w');
subplot(224)
plot3(y,z,w)
grid on
xlabel('y');ylabel('z');zlabel('w');