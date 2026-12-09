function [PSNR1,PSNR2, PSNR3]=embedding_PVO3images_Sao_et_al(image,B, m, n)%[PSNR1,PSNR2, PSNR3] [Ip1, Ip2, Ip3]
%embedding B into image, m, n are size of block
I=imread(image); Ip=uint8(I);
a=double(I);
s1=a; s2=a;s3=a;
[M, N] = size(a);
%m=1; n=2;
R = floor(M/m); C = floor(N/n); % follow the paper k=R*C and n=m*n
k=m*n; %the number of pixels in a block
c=1;% secret bits order
for i=1:R
    for j=1:C
        xx=a((i-1)*m+1:i*m, (j-1)*n+1:j*n);
        if(checkoverflow(xx)==1)
            xx=reshape(xx,1,m*n);
            x1=xx;x2=xx;x3=xx;[sx, ix] = sort(xx);%sx(i) == xx(ix(i)), i=1,2,...            
            if checkoverflow(xx)
                %embedding in maximum side
                bits=bin2dec(B(c:c+3));   c=c+4;
                [x1(ix(k)), x2(ix(k)), x3(ix(k))]=EmbedMax_improved(sx(k), bits);
                %embedding in maximum side
                bits=bin2dec(B(c:c+3)); c=c+4;
                [x1(ix(1)), x2(ix(1)), x3(ix(1))]=EmbedMin_improved(sx(1), bits);
            end
            
            x1=reshape(x1,m,n);
            x2=reshape(x2,m,n);
            x3=reshape(x3,m,n);
            s1((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x1;
            s2((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x2;
            s3((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x3;
            if c+8>length(B)
                break;
            end
        end
    end
    if c+8>length(B)
        break; 
    end
end
Ip1=uint8(s1); Ip2=uint8(s2);Ip3=uint8(s3);
%  ten1=[image(1:size(image,2)-4),'_sao1','.bmp'];
%  imwrite(Ip1,ten1,'bmp');
%  ten2=[image(1:size(image,2)-4),'_sao2','.bmp'];
%  imwrite(Ip2,ten2,'bmp');
%  ten3=[image(1:size(image,2)-4),'_sao','.bmp'];
%  imwrite(Ip3,ten3,'bmp');
 PSNR1=PSNR(Ip, Ip1);
 PSNR2=PSNR(Ip, Ip2);
 PSNR3=PSNR(Ip, Ip3);
end
%checking a block x have 0. 1. 254, 255 or not

function [ck]=checkoverflow(x)
ch=1;
for i=1:length(x)
    if (x(i)==0||x(i)==1||x(i)==254||x(i)==255)
        ch= 0;
        break;
    end
end
ck=ch;
end
function [x1, x2, x3]=EmbedMax_improved(x, b)
switch b
    case 0 %0000 
        x1 =x ;x2 =x ;x3 =x ;% 0 0 0
    case 1 %0001
        x1 =x ;x2 =x ;x3 =x +1; % 0 0 1
    case 2 %0010
        x1 =x ;x2 =x +1;x3 =x ; % 0 1 0
    case 3 %0011
        x1 =x ;x2 =x +1;x3 =x +1; % 0 1 1
    case 4 %0100
        x1 =x +1;x2 =x ;x3 =x ; % 1 0 0
    case 5 %0101
        x1 =x +1;x2 =x ;x3 =x +1; % 1 0 1
    case 6 %0110
        x1 =x +1;x2 =x +1;x3 =x ; %  1 1 0
    case 7 %0111
        x1 =x ;x2 =x ;x3 =x +2;% 0 0 2
    case 8 %1000
        x1 =x ;x2 =x+2;x3 =x ;% 0 2 0
    case 9 %1001
        x1 =x ;x2 =x +2;x3 =x +1; % 0 2 1
    case 10 %1010
        x1 =x +1;x2 =x ;x3 =x +2; % 1 0 2
    case 11 %1011
        x1 =x +1;x2 =x +2;x3 =x ;% 1 2 0
    case 12 %1100
        x1 =x +2;x2 =x ;x3 =x ; % 2 0 0
    case 13 %1101
        x1 =x +2;x2 =x ;x3 =x +1; % 2 0 1
    case 14 %1110
        x1 =x +2;x2 =x ;x3 =x +2; % 2 0 2
    case 15 %1111
        x1 =x +2;x2 =x +2;x3 =x ; % 2 2 0
end
end
function [x1, x2, x3]=EmbedMin_improved(x, b)
switch b
    case 0 %0000
        x1 =x ;x2 =x ;x3 =x ;
    case 6 %0110
        x1 =x ;x2 =x ;x3 =x -1;
    case 5 %0101
        x1 =x ;x2 =x -1;x3 =x ;
    case 4 %0100
        x1 =x ;x2 =x -1;x3 =x -1;
    case 3 %0011
        x1 =x -1;x2 =x ;x3 =x ;
    case 2 %0010
        x1 =x -1;x2 =x ;x3 =x -1;
    case 1 %0001
        x1 =x -1;x2 =x -1;x3 =x ;
    case 15 %1111
        x1 =x ;x2 =x ;x3 =x -2;
    case 14 %1110
        x1 =x ;x2 =x -2;x3 =x ;
    case 13 %1101
        x1 =x ;x2 =x -2;x3 =x -1;
    case 11 %1011
        x1 =x -1;x2 =x ;x3 =x -2;
    case 10 %1010
        x1 =x -1;x2 =x -2;x3 =x ;
    case 12 %1100
        x1 =x ;x2 =x -2;x3 =x -2;
    case 9 %1001
        x1 =x -2;x2 =x ;x3 =x -1;
    case 8 %1000
        x1 =x -2;x2 =x ;x3 =x -2;
    case 7 %0111
        x1 =x -2;x2 =x -2;x3 =x ;
end
end