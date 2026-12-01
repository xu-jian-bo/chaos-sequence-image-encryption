x=imread('Cameraman.jpg');
x=double(x(:,:,1));
r=input('请输入加密密钥key1：');
e=chenjiami(x,r);
subplot(141);
imshow(x,[]); 
title('原图像');
subplot(142);
imshow(e,[]);
title('加密图像');
imwrite(mat2gray(e),'改进后的加密图.jpg')

r1=input('请输入正确解密密钥key2：');
e1=chenjiemi(e,r1);
e1=mat2gray(e1);
subplot(143);
imshow(e1,[]);
title('正确解密图像');

r2=input('请输入错误解密密钥key3：');
e2=chenjiemi(e,r2);
e2=mat2gray(e2);
subplot(144);
imshow(e2,[]);
title('错误解密图像');