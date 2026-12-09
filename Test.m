function varargout = Test(varargin)
% TEST MATLAB code for Test.fig
%      TEST, by itself, creates a new TEST or raises the existing
%      singleton*.
%
%      H = TEST returns the handle to a new TEST or the handle to
%      the existing singleton*.
%
%      TEST('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in TEST.M with the given input arguments.
%
%      TEST('Property','Value',...) creates a new TEST or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before Test_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to Test_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help Test

% Last Modified by GUIDE v2.5 03-Aug-2026 17:40:59

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @Test_OpeningFcn, ...
    'gui_OutputFcn',  @Test_OutputFcn, ...
    'gui_LayoutFcn',  [] , ...
    'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before Test is made visible.
function Test_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to Test (see VARARGIN)

% Choose default command line output for Test
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes Test wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = Test_OutputFcn(hObject, eventdata, handles)
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in TestImages.
function TestImages_Callback(hObject, eventdata, handles)
% hObject    handle to TestImages (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
pathDir=uigetdir();
files = dir(fullfile(pathDir, '*.bmp'));
filename =strcat(pathDir,'\','testPSNR.xlsx');
tt=1;

excel={'TT','FileName' ,'NiuShen1','NiuShen2','Improved1','Improved2','Improved3'};
xlswrite(filename,excel,1,strcat('A',num2str(tt)));
%xlswrite(filename,excel,2,strcat('A',num2str(tt)));
%ex={'TT','FileName' ,'m','n','i1','i2','i3','i4','i5','PVO','IPVO','PVOK','GePVOK','NEW'};
%xlswrite(filename,ex,3,strcat('A',num2str(tt)));

[B]=getEmbeddedBits(20000);
for i=1:size(files)
    %     a= imread(strcat(pathDir,'\', files(i).name));
    %     if size(a, 3)==3
    %         a=rgb2gray(a);
    %     end
    %     %a=rgb2gray(a);
    %     a=double(a);
    image= strcat(pathDir,'\', files(i).name);
    for j=2:2
        for k=2:2
            tt=tt+1;
            [PSNR1NiuShen,PSNR2NiuShen]=embedding_NiuShen(image,B, sn, sm);
            [PSNR1improved,PSNR2improved, PSNR3improved]=embedding_PVO3images_improved(image,B, sn, sm);
            %A={PSNR_Chen,PSNR_ChinChenChang,PSNR_NiuShen,PSNR_Improved};
            %mi=min(cell2mat(A));
            excel={tt-1,strcat(pathDir,'\', files(i).name),PSNR1NiuShen,PSNR2NiuShen,PSNR1improved,PSNR2improved,PSNR3improved};
            xlswrite(filename,excel,1,strcat('A',num2str(tt)));
        end
    end
    
end

% --- Executes on button press in TestCapacity.
function TestCapacity_Callback(hObject, eventdata, handles)
% hObject    handle to TestCapacity (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
pathDir=uigetdir();
files = dir(fullfile(pathDir, '*.bmp'));
filename =strcat(pathDir,'\','testCapacity.xlsx');
tt=1;

excel={'TT','FileName' ,'NiuShen','Improved'};
xlswrite(filename,excel,1,strcat('A',num2str(tt)));
%xlswrite(filename,excel,2,strcat('A',num2str(tt)));
%ex={'TT','FileName' ,'m','n','i1','i2','i3','i4','i5','PVO','IPVO','PVOK','GePVOK','NEW'};
%xlswrite(filename,ex,3,strcat('A',num2str(tt)));

for i=1:size(files)
    %     a= imread(strcat(pathDir,'\', files(i).name));
    %     if size(a, 3)==3
    %         a=rgb2gray(a);
    %     end
    %     %a=rgb2gray(a);
    %     a=double(a);
    image= strcat(pathDir,'\', files(i).name);
    for j=2:2
        for k=2:2
            tt=tt+1;
            [Ca_NiuShen]=Capacity_NiuShen(image,sn, sm);
            [Ca_improved]=capacity_PVO3images_improved(image,sn, sm);
            excel={tt-1, files(i).name,Ca_NiuShen,Ca_improved};
            xlswrite(filename,excel,2,strcat('A',num2str(tt)));
        end
    end
end


function CapacityNew_Callback(hObject, eventdata, handles)
    pathDir = uigetdir();
    if isequal(pathDir, 0), return; end

    files = dir(fullfile(pathDir, '*.pgm'));
    if isempty(files)
        msgbox('Không tìm thấy file .bmp nào trong thư mục!', 'Lỗi');
        return;
    end

    filename = fullfile(pathDir, 'testCapacityNew2026_12.xlsx');
    [B] = getEmbeddedBits(2000000);

    allResults = cell(length(files) + 1, 6);
    allResults(1, :) = {'TT', 'FileName', 'NiuShen', 'Sao et al', 'Chen Chang', 'Improved'};

    hWait = waitbar(0, 'Đang tính toán dung lượng...'); % Thanh tiến trình

    try
        for i = 1:length(files)
            fullImagePath = fullfile(pathDir, files(i).name);
            
            % Gọi các hàm thuật toán (Giữ nguyên các hàm của bạn)
            caNiu = Capacity_NiuShen(fullImagePath, 1, 2);
            caSao = capacity_Sao_et_al(fullImagePath, 1, 2);
            [~, ~, ~, caChen] = embed_capacity_ChenChang(fullImagePath, B);
            caImp = capacity_PVO3images_DTCS_improved(fullImagePath, 1, 2);
            
            % Đưa vào Cell (Dùng num2cell nếu đầu ra là số thuần túy)
            allResults(i+1, :) = {i, files(i).name, caNiu, caSao, caChen, caImp};
            
            waitbar(i/length(files), hWait);
        end
        
        % Ghi file
        writecell(allResults, filename, 'Sheet', 1);
        delete(hWait);
        msgbox(['Thành công! File lưu tại: ', filename]);
        
    catch ME
        if stays(hWait), delete(hWait); end
        % Báo lỗi chi tiết
        errordlg(['Lỗi ghi file: ', ME.message], 'Lỗi hệ thống');
    end



% --- Executes on button press in PSNRNew.
function PSNRNew_Callback(hObject, eventdata, handles)
% hObject    handle to PSNRNew (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
pathDir=uigetdir();
files = dir(fullfile(pathDir, '*.bmp'));
filename =strcat(pathDir,'\','testPSNRproposedNew3RDH.xlsx');
tt=1;

excel={'TT','FileName','N0' ,'NiuShen1','NiuShen2','Sao et al 1','Sao et al 2','Sao et al 3','ChinChang1','ChinChang2','ChinChang3','Improved1','Improved2','Improved3'};
xlswrite(filename,excel,1,strcat('A',num2str(tt)));
for i=1:size(files)
image= strcat(pathDir,'\', files(i).name);
sn=2; sm=2;
%1
N0=100000;
for j=2:2
    for k=2:2
        tt=tt+1;        
        % image=strcat(pathDir,'\','Airplane.bmp');
         [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%2
N0=150000;
for j=2:2
    for k=2:2
        tt=tt+1;        
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%3
N0=200000;
for j=2:2
    for k=2:2
        tt=tt+1;        
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%4
N0=250000;
for j=2:2
    for k=2:2
        tt=tt+1;     
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%5
N0=300000;
for j=2:2
    for k=2:2
        tt=tt+1;
         [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};      
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%6
N0=350000;
for j=2:2
    for k=2:2
        tt=tt+1;
         [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};      
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%7
N0=400000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};      
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%8
N0=450000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);   
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};      
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%9
N0=500000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%10
N0=550000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%11
N0=600000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image,N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%12
N0=650000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%13
N0=700000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%14
N0=750000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
%15
N0=800000;
for j=2:2
    for k=2:2
        tt=tt+1;
        [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end 
print 'Xong'
end



% --- Executes on button press in PSNR100000.
function PSNR100000_Callback(hObject, eventdata, handles)
% hObject    handle to PSNR100000 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
pathDir=uigetdir();
files = dir(fullfile(pathDir, '*.bmp'));
filename =strcat(pathDir,'\','testPSNR1000003RDH.xlsx');
tt=1;

excel={'TT','FileName','N0' ,'NiuShen1','NiuShen2','Sao et al 1','Sao et al 2','Sao et al 3','ChinChang1','ChinChang2','ChinChang3','Improved1','Improved2','Improved3'};
xlswrite(filename,excel,1,strcat('A',num2str(tt)));
for i=1:size(files)
image= strcat(pathDir,'\', files(i).name);
sn=2; sm=2;
%1
N0=100000;
for j=2:2
    for k=2:2
        tt=tt+1;        
        % image=strcat(pathDir,'\','Airplane.bmp');
         [B]=getEmbeddedBits(N0);
        [NiuShen1,NiuShen2,ca_NiuShen]=embedding_NiuShen(image,B, sn, sm);
         [Sao1,Sao2, Sao3]=embedding_PVO3images_Sao_et_al(image,B, sn, sm);
         [ChinChang1,ChinChang2, ChinChang3, caCC]=embed_capacity_ChenChang(image, B);
        [PSNR1improved,PSNR2improved,PSNR3improved]=embedding_PVO3images_DTCS_improved(image,B, sn, sm);
        excel={tt-1,image, N0, NiuShen1,NiuShen2,Sao1,Sao2, Sao3, ChinChang1,ChinChang2, ChinChang3,PSNR1improved,PSNR2improved,PSNR3improved};
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
print 'Xong'
end


% --- Executes on button press in pushbuttonSDCC.
function pushbuttonSDCC_Callback(hObject, eventdata, handles)

pathDir=uigetdir();
files = dir(fullfile(pathDir, '*.bmp'));
filename =strcat(pathDir,'\','testSDCCNCCSSIM22.xlsx');
tt=1;

excel={'TT','FileName','N0' ,'SD','CC','NCC','SSIM'};
xlswrite(filename,excel,1,strcat('A',num2str(tt)));
for i=1:size(files)
image= strcat(pathDir,'\', files(i).name);
sn=2; sm=2;
%1
N0=500000;
for j=2:2
    for k=2:2
        tt=tt+1;               
         [B]=getEmbeddedBits(N0);
        [SD, CC, NCC, avgSSIM] = calculate_CC_NCC(image, B, sn, sm);
        excel={tt-1,image, N0,SD, CC, NCC, avgSSIM };
        xlswrite(filename,excel,1,strcat('A',num2str(tt)));
    end
end
print 'Xong'
end