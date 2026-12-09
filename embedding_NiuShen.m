function [PSNR1,PSNR2,ca]=embedding_NiuShen(image,B, m, n)
%embedding B into image, m, n are size of block
I=imread(image);
I1=uint8(I);
a=double(I);
s1=a; s2=a;
[M, N] = size(a);
%m=1; n=2;
R = floor(M/m); C = floor(N/n); % follow the paper k=R*C and n=m*n
k=m*n; %the number of pixels in a block
l=0; %the position of bits will be embed
for i=1:R
    for j=1:C
        xx=a((i-1)*m+1:i*m, (j-1)*n+1:j*n);
        if(checkoverflow(xx)==1)
            xx=reshape(xx,1,m*n);
            x1=xx;x2=xx;[sx, ix] = sort(xx);%sx(i) == xx(ix(i)), i=1,2,...
            PEmax=sx(k)-sx(k-1) ;
            PEmin=sx(1)-sx(2);
            %embedding in maximum side
            if(B(l+1)=='0')
                %b=B(l+1)
                l=l+1; %embed a bit and nochange for cover pixel
            else
                if (PEmax==0||PEmax==1)
                    bits=bin2dec(B(l+1:l+3))-2;                    
                    %b=B(l+1:l+3)
                    l=l+3;
                else
                    if(PEmax>1)
                        bits=bin2dec(B(l+1:l+2));                        
                        %b=B(l+1:l+2)
                        l=l+2;
                    end
                end
                if (mod(bits,2)==1)
                    x2(ix(k))=x2(ix(k))+floor(bits/2);
                else
                    x1(ix(k))=x2(ix(k))+(bits/2);
                end                
            end
            %embedding in minimum side
            if(B(l+1)=='0')
                %b=B(l+1)
                %embed a bit and nochange for cover pixel
                l=l+1;
            else
                if (PEmin==0||PEmin==-1)
                    bits=bin2dec(B(l+1:l+3))-2;
                    %b=B(l+1:l+3)
                    l=l+3;
                else
                    if(PEmin<-1)
                        bits=bin2dec(B(l+1:l+2));
                        %b=B(l+1:l+2)
                        l=l+2;
                    end
                end
                if (mod(bits,2)==1)
                    x1(ix(1))=x1(ix(1))-floor(bits/2);
                else
                    x2(ix(1))=x2(ix(1))-(bits/2);
                end
            end
            x1=reshape(x1,m,n);
            x2=reshape(x2,m,n);
            s1((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x1;
            s2((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x2;
            if l+6>length(B)
                break;
            end
        end
    end
    if l+6>length(B)
        break;
    end
end
ca=l;
Ip1=uint8(s1); Ip2=uint8(s2);
 % ten1=[image(1:size(image,2)-4),'_StegoNiuShen1','.bmp'];
 % imwrite(Ip1,ten1,'bmp');
 % ten2=[image(1:size(image,2)-4),'_StegoNiuShen2','.bmp'];
 % imwrite(Ip2,ten2,'bmp');
  PSNR1=PSNR(I1, Ip1);
 PSNR2=PSNR(I1, Ip2);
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