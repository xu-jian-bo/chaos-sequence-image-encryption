%原图的主对角线的相邻像素相关性
a=imread('feng.jpg');
a=rgb2gray(a);
[~,M] = size(a);
for k=1:(M-1)
    i=k;
    x(k)=a(i,i);
    y(k)=a(i+1,i);
end
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i));
end
ex=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(y(i));
end
ey=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i))*double(x(i));
end
ex2=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(y(i))*double(y(i));
end
ey2=sum/(M-1);
dx=ex2-ex*ex;
dy=ey2-ey*ey;
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i))*double(y(i));
end
exy=sum/(M-1);
cov=exy-ex*ey;
dx=double(dx);
dy=double(dy);
xg=cov/(sqrt(dx)*sqrt(dy));
yuan=abs(xg);
fprintf('原图相关性为%d\n',yuan);

%改进前的加密图的主对角线的相邻像素相关性
a=imread('改进前的加密图.jpg');
[~,M] = size(a);
for k=1:(M-1)
    i=k;
    x(k)=a(i,i);
    y(k)=a(i+1,i);
end
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i));
end
ex=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(y(i));
end
ey=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i))*double(x(i));
end
ex2=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(y(i))*double(y(i));
end
ey2=sum/(M-1);
dx=ex2-ex*ex;
dy=ey2-ey*ey;
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i))*double(y(i));
end
exy=sum/(M-1);
cov=exy-ex*ey;
dx=double(dx);
dy=double(dy);
xg=cov/(sqrt(dx)*sqrt(dy));
qian=abs(xg);
fprintf('改进前的密文相关性为%d\n',qian);

%改进后的加密图的主对角线的相邻像素相关性
a=imread('改进后的加密图.jpg');
[~,M] = size(a);
for k=1:(M-1)
    i=k;
    x(k)=a(i,i);
    y(k)=a(i+1,i);
end
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i));
end
ex=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(y(i));
end
ey=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i))*double(x(i));
end
ex2=sum/(M-1);
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(y(i))*double(y(i));
end
ey2=sum/(M-1);
dx=ex2-ex*ex;
dy=ey2-ey*ey;
sum=0.0;
sum=double(sum);
for i=1:(M-1)
    sum=sum+double(x(i))*double(y(i));
end
exy=sum/(M-1);
cov=exy-ex*ey;
dx=double(dx);
dy=double(dy);
xg=cov/(sqrt(dx)*sqrt(dy));
hou=abs(xg);
fprintf('改进后的密文相关性为%d\n',hou);