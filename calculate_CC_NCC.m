function [SD, CC, NCC, avgSSIM] = calculate_CC_NCC(image, B, m, n)
% CALCULATE_CC_NCC Tính các chỉ số SD, CC, NCC, SSIM trung bình cho 3 ảnh stego.

    % 1. Nhúng tin để lấy 3 ảnh stego
    [Ip1, Ip2, Ip3] = embedding_DTCS_improved(image, B, m, n);
    I = imread(image);
    
    % Nếu là ảnh RGB, chuyển về xám (tránh lỗi ma trận 3D)
    if size(I, 3) == 3
        I = rgb2gray(I);
    end
    
    Ip  = double(I);
    Ip1 = double(Ip1);
    Ip2 = double(Ip2);
    Ip3 = double(Ip3);

    % 2. TÍNH ĐỘ LỆCH CHUẨN (SD)
    sd_cover = std(Ip(:));
    sd_Ip1   = std(Ip1(:));
    sd_Ip2   = std(Ip2(:));
    sd_Ip3   = std(Ip3(:));
    SD       = abs(3 * sd_cover - sd_Ip1 - sd_Ip2 - sd_Ip3) / 3;

    % 3. CHUYỂN THÀNH VECTOR 1D ĐỂ TÍNH CC, NCC, SSIM
    Ip  = Ip(:);
    Ip1 = Ip1(:);
    Ip2 = Ip2(:);
    Ip3 = Ip3(:);

    mean_cover = mean(Ip);
    mean1 = mean(Ip1); 
    mean2 = mean(Ip2); 
    mean3 = mean(Ip3);

    % -------------------------------------------------------------
    % 4. TÍNH CORRELATION COEFFICIENT (CC)
    % -------------------------------------------------------------
    var_cover = sum((Ip - mean_cover).^2);
    
    CC1 = sum((Ip - mean_cover) .* (Ip1 - mean1)) / sqrt(var_cover * sum((Ip1 - mean1).^2));
    CC2 = sum((Ip - mean_cover) .* (Ip2 - mean2)) / sqrt(var_cover * sum((Ip2 - mean2).^2));
    CC3 = sum((Ip - mean_cover) .* (Ip3 - mean3)) / sqrt(var_cover * sum((Ip3 - mean3).^2));
    
    CC = (CC1 + CC2 + CC3) / 3; % Đã sửa: CC1 + CC2 + CC3

    % -------------------------------------------------------------
    % 5. TÍNH NORMALIZED CROSS-CORRELATION (NCC)
    % -------------------------------------------------------------
    norm_cover = norm(Ip);
    
    NCC1 = sum(Ip .* Ip1) / (norm_cover * norm(Ip1));
    NCC2 = sum(Ip .* Ip2) / (norm_cover * norm(Ip2));
    NCC3 = sum(Ip .* Ip3) / (norm_cover * norm(Ip3));
    
    NCC = (NCC1 + NCC2 + NCC3) / 3;

    % -------------------------------------------------------------
    % 6. TÍNH STRUCTURAL SIMILARITY (SSIM)
    % -------------------------------------------------------------
    C1 = (0.01 * 255)^2;
    C2 = (0.03 * 255)^2; 

    sigma_cover_sq = var(Ip, 1);
    sigma1_sq      = var(Ip1, 1);
    sigma2_sq      = var(Ip2, 1);
    sigma3_sq      = var(Ip3, 1);

    % Hiệp phương sai (Covariance)
    cov1 = mean((Ip - mean_cover) .* (Ip1 - mean1));
    cov2 = mean((Ip - mean_cover) .* (Ip2 - mean2));
    cov3 = mean((Ip - mean_cover) .* (Ip3 - mean3)); % Đã sửa: dùng Ip3

    ssim_val1 = ((2 * mean_cover * mean1 + C1) * (2 * cov1 + C2)) / ((mean_cover^2 + mean1^2 + C1) * (sigma_cover_sq + sigma1_sq + C2));
    ssim_val2 = ((2 * mean_cover * mean2 + C1) * (2 * cov2 + C2)) / ((mean_cover^2 + mean2^2 + C1) * (sigma_cover_sq + sigma2_sq + C2));
    ssim_val3 = ((2 * mean_cover * mean3 + C1) * (2 * cov3 + C2)) / ((mean_cover^2 + mean3^2 + C1) * (sigma_cover_sq + sigma3_sq + C2));

    avgSSIM = (ssim_val1 + ssim_val2 + ssim_val3) / 3;
end