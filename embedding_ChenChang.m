function [PSNR1,PSNR2, PSNR3]=embedding_ChenChang(image, B)%[PSNR1,PSNR2, PSNR3, ca] [Ip1, Ip2, Ip3, ca]
%%%%Reversible data hiding based on three shadow images using rhombus magic
%%%%matrix - Sisheng Chen, Chin Cheng Chang 2021
%embedding capacity of the image, m, n are size of block
I=imread(image);
a=double(I);
s1=a; s2=a;s3=a;
[M, N] = size(a);
m=1; n=2;
R = floor(M/m); C = floor(N/n); % follow the paper k=R*C and n=m*n
b=1;
c=0; % capacity
countOfOverFlow=0; %sum of blocks have 0,1,254, 255
for i=1:R
    for j=1:C
        xx=a((i-1)*m+1:i*m, (j-1)*n+1:j*n);
        if(checkoverflow(xx)==1)
            xx=reshape(xx,1,m*n);                  
            if checkoverflow(xx)
                if length(B)<b+2
                    break;
                end
                bits=bin2dec(B(b:b+2));                
                if bits>4 
                    bits=bin2dec(B(b:b+1));
                    b=b+2;
                else
                    b=b+3;
                end
                d=bits;
                 if length(B)<b+2
                    break;
                end
                bits=bin2dec(B(b:b+2)); 
                if bits>5 
                    bits=bin2dec(B(b:b+1));
                    b=b+2;
                else
                    b=b+3;
                end
                e=bits;
                if length(B)<b+2
                    break;
                end
                bits=bin2dec(B(b:b+2));                
                if bits>4 
                    bits=bin2dec(B(b:b+1));
                    b=b+2;
                    kb=2;
                else
                    b=b+3;
                    kb=3;
                end
                h=bits;
                x=xx(1); y=xx(2);
                [x1, y1,x2, y2, x3, y3,ck]=embedInABlock(x,y,d,e,h);               
                if ck==false
                    b=b-kb;
                end
            else
                countOfOverFlow=countOfOverFlow+1;
            end           
            s1((i-1)*m+1:i*m, (j-1)*n+1:j*n)=[x1, y1];
            s2((i-1)*m+1:i*m, (j-1)*n+1:j*n)=[x2, y2];
            s3((i-1)*m+1:i*m, (j-1)*n+1:j*n)=[x3, y3];
        end        
    end   
end
    %ca=b-countOfOverFlow*10;
     Ip1=uint8(s1); Ip2=uint8(s2);Ip3=uint8(s3);
%     ten1=[image(1:size(image,2)-4),'_chenChang1','.tif'];
%      ten1=strcat(pathDir,'\',ten1);
%     imwrite(Ip1,ten1,'tif');
%     ten2=[image(1:size(image,2)-4),'_chenChang2','.tif'];
%      ten2=strcat(pathDir,'\',ten2);
%     imwrite(Ip2,ten2,'tif');
%     ten3=[image(1:size(image,2)-4),'_chenChang3','.tif'];
%      ten3=strcat(pathDir,'\',ten3);
%     imwrite(Ip3,ten3,'tif');
    PSNR1=PSNR(I, Ip1);
PSNR2=PSNR(I, Ip2);
PSNR3=PSNR(I, Ip3);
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

function [x1, y1,x2, y2, x3, y3, ck]=embedInABlock(x,y,d,e,h)%
%embed in a block
[x1d, y1d,x2d, y2d, x3d, y3d]=embed_d(x,y, d);
[x1e, y1e,x2e, y2e, x3e, y3e]=embed_e(e,x1d, y1d,x2d, y2d, x3d, y3d);
fx=mod((x1e+2*y1e),5);
fy=mod((x2e+2*y2e),5);
fz=mod((x3e+2*y3e),5);
x1=x1e; y1=y1e; x2=x2e; y2=y2e; x3=x3e; y3=y3e;
ck=false;
if (fx==fy) && (fy==fz)
    [x1, y1,x2, y2, x3, y3]=embed_h(h,x,y, x1d, y1d,x2d, y2d, x3d, y3d,x1e, y1e,x2e, y2e, x3e, y3e);   
    ck=true;
end
end

function [x1d, y1d, x2d, y2d, x3d, y3d]=embed_d(x,y,d)
s=mod((x+2*y),5);
switch d
    case s 
        a1 =0 ;b1=1;a2 =1;b2=-1 ;a3 =-2 ;b3=0;
    case mod(s+1,5)
        a1 =1 ;b1=0;a2 =-1;b2=1 ;a3 =0 ;b3=-2;
    case mod(s+2,5)
        a1 =0 ;b1=1;a2 =-1;b2=-1 ;a3 =2 ;b3=0;
    case mod(s+3,5)
        a1 =0 ;b1=-1;a2 =1;b2=1 ;a3 =-2 ;b3=0;
    case mod(s+4,5)
        a1 =-1 ;b1=0;a2 =1;b2=-1 ;a3 =0 ;b3=2;
end
x1d=x+a1; y1d=y+b1; 
x2d=x+a2; y2d=y+b2; 
x3d=x+a3; y3d=y+b3;
end

function [x1e, y1e,x2e, y2e, x3e, y3e]=embed_e(e,x1d, y1d,x2d, y2d, x3d, y3d)
switch e
    case 0 
        x1e=x1d; y1e=y1d; x2e=x2d; y2e=y2d; x3e=x3d; y3e=y3d;
    case 1
        x1e=x1d; y1e=y1d; x2e=x3d; y2e=y3d; x3e=x2d; y3e=y2d;
    case 2
        x1e=x2d; y1e=y2d; x2e=x1d; y2e=y1d; x3e=x3d; y3e=y3d;
    case 3
        x1e=x2d; y1e=y2d; x2e=x3d; y2e=y3d; x3e=x1d; y3e=y1d;
    case 4
        x1e=x3d; y1e=y3d; x2e=x1d; y2e=y1d; x3e=x2d; y3e=y2d;
    case 5 
        x1e=x3d; y1e=y3d; x2e=x2d; y2e=y2d; x3e=x1d; y3e=y1d;  
end
end

function [x1h, y1h,x2h, y2h, x3h, y3h]=embed_h(h,x,y, x1d, y1d,x2d, y2d, x3d, y3d,x1e, y1e,x2e, y2e, x3e, y3e)%
%embed h when fx, fy, fz all equal zero
x1h=x1e; y1h=y1e; x2h=x2e; y2h=y2e; x3h=x3e; y3h=y3e;
if x1e==x3d
    switch h
        case 0
            x1h=x3d; y1h=y3d;
        case 1
            x1h=x2d; y1h=y2d;
        case 2
            x1h=x1d; y1h=y1d;
        case 3
            x1h=x2d; y1h=y2d;
        case 4
            x1h=x; y1h=y;
    end
else
    if x2e==x3d
        switch h
            case 0
                x2h=x3d; y2h=y3d;
            case 1
                x2h=x2d; y2h=y2d;
            case 2
                x2h=x1d; y2h=y1d;
            case 3
                x2h=x2d; y2h=y2d;
            case 4
                x2h=x; y2h=y;
        end
    else
        if x3e==x3d
            switch h
                case 0
                    x3h=x3d; y3h=y3d;
                case 1
                    x3h=x2d; y3h=y2d;
                case 2
                    x3h=x1d; y3h=y1d;
                case 3
                    x3h=x2d; y3h=y2d;
                case 4
                    x3h=x; y3h=y;
            end
        end
    end
end
end