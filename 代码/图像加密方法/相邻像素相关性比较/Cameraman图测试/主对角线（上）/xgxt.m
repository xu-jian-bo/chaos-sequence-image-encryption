x=imread('Cameraman.jpg');
subplot(141)
imshow(x);
title('Cameraman图');
hold on   

x=double(x);
[m,n]=size(x);
for i=1:m-1
    y1=x(i,i);
    y2=x(i+1,i);
    subplot(142)
    plot(y1,y2,'.');
    title('Cameraman图的相邻像素相关性图');
    axis([0 300 0 300]);
    hold on   
end

x=imread('改进前的加密图.jpg');
x=double(x);
[m,n]=size(x);
for i=1:m-1
    y1=x(i,i);
    y2=x(i+1,i);
    subplot(143)
    plot(y1,y2,'.');
    title('改进前的相邻像素相关性图');
    axis([0 300 0 300]);
    hold on   
end

x=imread('改进后的加密图.jpg');
x=double(x);
[m,n]=size(x);
for i=1:m-1
    y1=x(i,i);
    y2=x(i+1,i);
    subplot(144)
    plot(y1,y2,'.');
    title('改进后的相邻像素相关性图');
    axis([0 300 0 300]);
    hold on   
end