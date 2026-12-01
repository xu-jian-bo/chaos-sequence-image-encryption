function e=chenjiami(x,data)
y0=data(1:4);
[m,n]=size(x);
num=1;
x0=0; %起始时间点
xf=200;%终止时间点
[t,ym]=ode45('chd',x0:0.001:xf,y0);
N=m*n;
r=round(mod((abs(ym(100:m+99,1))-floor(abs(ym(100:m+99,1))))*10^14,m));
c=round(mod((abs(ym(100:n+99,2))-floor(abs(ym(100:n+99,2))))*10^14,n));

for i=1:m 
    if(r(i,1)==0)
        r(i,1)=10;
    end
    x([1 r(i,1)],:)=x([r(i,1) 1],:);
end
for i=1:n
    if(c(i,1)==0)
        c(i,1)=10;
    end
    x(:,[1 c(i,1)])=x(:,[c(i,1) 1]);
end


for i=1:4
    ymm(:,i)=round(mod((abs(ym(100:N+99,i))-floor(abs(ym(100:N+99,i))))*10^14,256));
end
yz=ymm(:,1)+ymm(:,2)+ymm(:,3)+ymm(:,4);
yp=mod(yz,256);
for i=1:m
    for j=1:n   
       e(i,j)=bitxor(x(i,j),yp(num,1));
       e(i,j)=mod(e(i,j),256);
       num=num+1;
    end
end