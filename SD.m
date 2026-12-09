function [sd_diff] = SD(image,B, m, n)
    % Convert sang kiểu double để đảm bảo độ chính xác tính toán
    [Ip1, Ip2, Ip3]=embedding_improved(image,B, m, n);
    I=imread(image);
    Ip=double(I);
    Ip1 = double(Ip1);
    Ip2 = double(Ip2);
    Ip3 = double(Ip3);
    % Tính độ lệch chuẩn toàn cục của từng ảnh
    sd_cover = std(Ip(:));
    sd_Ip1 = std(Ip1(:));
    sd_Ip2 = std(Ip2(:));
    sd_Ip3 = std(Ip3(:));
    sd_diff = abs(3*sd_cover-sd_Ip1-sd_Ip2-sd_Ip3)/3;
end

