function [ca]=capacity_PVO3images_DTCS_improved(image,m, n)%[PSNR1,PSNR2, PSNR3] [Ip1, Ip2, Ip3]
%embedding capacity of the image, m, n are size of block
I=imread(image);
a=double(I);
[M, N] = size(a);
%m=1; n=2;
R = floor(M/m); C = floor(N/n); % follow the paper k=R*C and n=m*n
c=0;% capacity
for i=1:R
    for j=1:C
        xx=a((i-1)*m+1:i*m, (j-1)*n+1:j*n);
        if(checkoverflow(xx)==1)
            xx=reshape(xx,1,m*n);                  
            if checkoverflow(xx)
                c=c+8.375;
            end            
        end
    end   
end
ca=c;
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
