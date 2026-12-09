function [PSNR1,PSNR2, PSNR3]=embedding_PVO3images_DTCS_improved(image,B, m, n)%[PSNR1,PSNR2, PSNR3] [Ip1, Ip2, Ip3]
%embedding B into image, m, n are size of block
I=imread(image);
a=double(I);
s1=a; s2=a;s3=a;
[M, N] = size(a);
%m=1; n=2;
R = floor(M/m); C = floor(N/n); % follow the paper k=R*C and n=m*n
k=m*n; %the number of pixels in a block
c=0;% secret bits order
for i=1:R
    for j=1:C
        xx=a((i-1)*m+1:i*m, (j-1)*n+1:j*n);
        if(checkoverflow(xx)==1)
            xx=reshape(xx,1,m*n);
            x1=xx;x2=xx;x3=xx;  [sx, ix] = sort(xx);  %sx(i) == xx(ix(i)), i=1,2,...
            if checkoverflow(xx)
                %embedding in maximum side
                [id, No]=TakeElemnentFromB(B,c);
                c=c+id;
                [xa,xb,xc]=EmbedMax_DTCS_improved(No);
                x1(ix(k))=x1(ix(k))+xa; x2(ix(k))=x2(ix(k))+xb; x3(ix(k))=x3(ix(k))+xc;
                %embedding in maximum side
                if c+5>length(B)
                    break;
                end
                [id, No]=TakeElemnentFromB(B,c);
                c=c+id;
                [xa,xb,xc]=EmbedMin_DTCS_improved(No);
                x1(ix(1))=x1(ix(1))+xa; x2(ix(1))=x2(ix(1))+xb; x3(ix(1))=x3(ix(1))+xc;
            end

            x1=reshape(x1,m,n);
            x2=reshape(x2,m,n);
            x3=reshape(x3,m,n);
            s1((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x1;
            s2((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x2;
            s3((i-1)*m+1:i*m, (j-1)*n+1:j*n)=x3;
        end
        if c+5>length(B)
            break;
        end
    end
    if c+5>length(B)
        break;
    end
end
Ip=uint8(I);
Ip1=uint8(s1);
Ip2=uint8(s2);
Ip3=uint8(s3);
PSNR1=PSNR(Ip, Ip1);
PSNR2=PSNR(Ip, Ip2);
PSNR3=PSNR(Ip, Ip3);
  ten1=[image(1:size(image,2)-4),'_proposed1','.bmp'];
  imwrite(Ip1,ten1,'bmp');
  ten2=[image(1:size(image,2)-4),'_proposed2','.bmp'];
  imwrite(Ip2,ten2,'bmp');
  ten3=[image(1:size(image,2)-4),'_proposed3','.bmp'];
  imwrite(Ip3,ten3,'bmp');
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
function [x1, x2, x3]=EmbedMax_DTCS_improved(No)
% %%
% No.	1	2	3	4	5	6	7	8	9	10
% bits	00000	00001	00010	00011	00100	00101	0011	0100	0101	0110
% No.	11	12	13	14	15	16	17	18	19
% bits	0111	1000	1001	1010	1011	1100	1101	1110	1111
% %%
switch No
    case 1
        x1=	0	;	x2=	0	;	x3=	0	;
    case 2
        x1=	0	;	x2=	0	;	x3=	1	;
    case 3
        x1=	0	;	x2=	1	;	x3=	0	;
    case 4
        x1=	1	;	x2=	0	;	x3=	0	;
    case 5
        x1=	1	;	x2=	0	;	x3=	1	;
    case 6
        x1=	1	;	x2=	1	;	x3=	0	;
    case 7
        x1=	0	;	x2=	1	;	x3=	1	;
    case 8
        x1=	0	;	x2=	0	;	x3=	2	;
    case 9
        x1=	0	;	x2=	2	;	x3=	0	;
    case 10
        x1=	2	;	x2=	0	;	x3=	0	;
    case 11
        x1=	0	;	x2=	2	;	x3=	1	;
    case 12
        x1=	1	;	x2=	0	;	x3=	2	;
    case 13
        x1=	1	;	x2=	2	;	x3=	0	;
    case 14
        x1=	0	;	x2=	1	;	x3=	2	;
    case 15
        x1=	2	;	x2=	0	;	x3=	1	;
    case 16
        x1=	2	;	x2=	1	;	x3=	0	;
    case 17
        x1=	0	;	x2=	2	;	x3=	2	;
    case 18
        x1=	2	;	x2=	0	;	x3=	2	;
    otherwise
        x1=	2	;	x2=	2	;	x3=	0	;
end
end
function [x1, x2, x3]=EmbedMin_DTCS_improved(No)
% %%
% No.	1	2	3	4	5	6	7	8	9	10
% bits	00000	00001	00010	00011	00100	00101	0011	0100	0101	0110
% No.	11	12	13	14	15	16	17	18	19
% bits	0111	1000	1001	1010	1011	1100	1101	1110	1111
% %%
switch No
    case 1
        x1=	0	;	x2=	0	;	x3=	0	;
    case 2
        x1=	0	;	x2=	0	;	x3=	-1	;
    case 3
        x1=	0	;	x2=	-1	;	x3=	0	;
    case 4
        x1=	-1	;	x2=	0	;	x3=	0	;
    case 5
        x1=	-1	;	x2=	0	;	x3=	-1	;
    case 6
        x1=	-1	;	x2=	-1	;	x3=	0	;
    case 7
        x1=	0	;	x2=	-1	;	x3=	-1	;
    case 8
        x1=	0	;	x2=	0	;	x3=	-2	;
    case 9
        x1=	0	;	x2=	-2	;	x3=	0	;
    case 10
        x1=	-2	;	x2=	0	;	x3=	0	;
    case 11
        x1=	0	;	x2=	-2	;	x3=	-1	;
    case 12
        x1=	-1	;	x2=	0	;	x3=	-2	;
    case 13
        x1=	-1	;	x2=	-2	;	x3=	0	;
    case 14
        x1=	0	;	x2=	-1	;	x3=	-2	;
    case 15
        x1=	-2	;	x2=	0	;	x3=	-1	;
    case 16
        x1=	-2	;	x2=	-1	;	x3=	0	;
    case 17
        x1=	-2	;	x2=	-2	;	x3=	0	;
    case 18
        x1=	-2	;	x2=	0	;	x3=	-2	;
    otherwise
        x1=	0	;	x2=	-2	;	x3=	-2	;
end
end

function [i, No]=TakeElemnentFromB(B, n)
k=length(B);
if length(B(n+1:k))>=4
    switch B(n+1:n+4)
        case '0000'
            if length(B(n+1:k))>=5
                i=5;
                if B(n+i)=='0'
                    No=1;
                else
                    No=2;
                end
            else
                i=4;
                No=1;%-> xuất sẽ không thực sự chính xác nếu không có thông tin độ dài bít nhúng
            end
        case '0001'
            if length(B(n+1:k))>=5
                i=5;
                if B(n+i)=='0'
                    No=3;
                else
                    No=4;
                end
            else
                i=4;
                No=3;
            end
        case '0010'
            if length(B(n+1:k))>=5
                i=5;
                if B(n+i)=='0'
                    No=5;
                else
                    No=6;
                end
            else
                i=4;
                No=5;
            end
        case '0011'
            i=4;No=7;
        case '0100'
            i=4;No=8;
        case '0101'
            i=4;No=9;
        case '0110'
            i=4;No=10;
        case '0111'
            i=4;No=11;
        case '1000'
            i=4;No=12;
        case '1001'
            i=4;No=13;
        case '1010'
            i=4;No=14;
        case '1011'
            i=4;No=15;
        case '1100'
            i=4;No=16;
        case '1101'
            i=4;No=17;
        case '1110'
            i=4;No=18;
        otherwise
            i=4;No=19;
    end
end
end