x=imread('feng.jpg');
x=rgb2gray(x);
hist_im=imhist(x);
x=double(x(:,:,1));
r=input('请输入加密密钥key1：');
e=chenjiami(x,r);
e=im2uint8(mat2gray(e));
hist_im1=imhist(e);

subplot(121);
bar(hist_im);
title('原图像的直方图');

subplot(122);
bar(hist_im1);
title('加密图像的直方图');
axis([0 300 0 350]);