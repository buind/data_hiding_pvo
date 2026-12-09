function [Ca]=Capacity_NiuShen(image,m, n)
%An novel pixel value ordering reversible data hiding based on dual image -
%Y. Niu and S. Shen 2022
%Capacity of method, m, n are size of block
I=imread(image);
a=double(I);
[M, N] = size(a);
R = floor(M/m); C = floor(N/n); % follow the paper k=R*C and n=m*n
l=0; %the position of bits will be embed
for i=1:R
    for j=1:C
        xx=a((i-1)*m+1:i*m, (j-1)*n+1:j*n);
        xx=reshape(xx,1,m*n);
        if(checkoverflow(xx)==1)
            %embedding in maximum side
            l=l+4.5; %0.25*1+0.5*3+0.25*2; at max and min *2
        end
    end
    
end
Ca=l;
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