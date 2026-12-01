y0=[-4 -3 5 -6];
x0=0; %起始时间点
xf=200;%终止时间点
[t,ym]=ode45('chd',x0:0.001:xf,y0);
%生成四组序列
x = ym(:,1);
y = ym(:,2);
z = ym(:,3);
w = ym(:,4);

%N个序列值进行测试
N=100000;
%二值化
for i = 1:N
    if(x(i)>=0)
        x(i)=1;
    end
    if(x(i)<0)
        x(i)=0;
    end
end
%计算平衡度
sum = 0;
for i = 1:N
    sum = sum+x(i);
end
E = abs((N-sum)-sum)/N %平衡度
sum %“1”的个数
N-sum %“0”的个数
%画图
sum=0;
for i=1:N
    sum = sum+x(i);
    sum1 = sum;
    sum0 = i-sum1;
    E = abs(sum1-sum0)/i;
    plot(i,E,'o');
    hold on;
end