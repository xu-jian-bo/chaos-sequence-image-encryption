y0=[-4 -3 5];
x0=0; %起始时间点
xf=200;%终止时间点
[t,ym]=ode45('chd',x0:0.001:xf,y0);
%生成三组序列
x = ym(:,1);
y = ym(:,2);
z = ym(:,3);

%求序列的自相关性
[cory,lag] = xcorr(x,'unbiased');
plot(lag/1000,cory,'k');
axis([-200 200 -100 100]);