clc;
clear;


% 1. [1 1] * [1 1]
res1 = conv([1 1], [1 1]);
disp('1. [1 1] * [1 1] =');
disp(res1);

% 2. [1 1] * [-1 1]
res2 = conv([1 1], [-1 1]);
disp('2. [1 1] * [-1 1] =');
disp(res2);

% 3. [1 -1] * [1 -1]
res3 = conv([1 -1], [1 -1], 'full');
disp('3. [1 -1] * [1 -1] =');
disp(res3);

% 4. ([1 1 1] * [-1; 0; 1]) + [1 -2 1]
temp4 = conv([1 1 1], [-1 0 1],'same');
disp(temp4);
res4 = temp4 + [1 -2 1];
disp('4. ([1 1 1] * [-1; 0; 1]) + [1 -2 1] =');
disp(res4);

% 5. 2D convolution of:
A5 = [0 1 0; 1 1 1; 0 1 0];
B5 = [0 1 0; 1 1 1; 0 1 0];
res5 = conv2(A5, B5, 'full');
disp('5. 2D convolution =');
disp(res5);

% 6. [-1; 0; 1] * [0 1 0]
res6 = conv2([-1; 0; 1], [0 1 0]);
disp('6. [-1; 0; 1] * [0 1 0] =');
disp(res6);

% 7. [-1 0 1] * [1 1 1]
res7 = conv([-1 0 1], [1 1 1]);
disp('7. [-1 0 1] * [1 1 1] =');
disp(res7);

clc;
clear;

% 1.
pascal = [1 6 15 20 15 6 1];

n = 6;
binomial_filter = zeros(1, n+1);
for k = 0:n
    binomial_filter(k+1) = nchoosek(n, k);
end
disp('Binomial filter (1x7):');
disp(binomial_filter);

% 2.

h1 = [1 6 15 20 15 6 1];  % 1D binomial
h2D = h1' * h1;           % Outer product to get 2D kernel
disp('2D Binomial filter (7x7):');
disp(h2D);

%3.

h2D_normalized = h2D / sum(h2D(:));
disp('Normalized 2D Binomial filter:');
disp(h2D_normalized);

%4.
% Smoothing (low-pass filtering): Reduce image noise while preserving edges better than box filters.

% Why Normalize?
% To prevent increasing or decreasing the overall intensity of the image.



clc;
clear;

% Load and display original image
I = imread('peppers.png');
figure; imshow(I); title('Original peppers image');

% Convert to grayscale
Igray = rgb2gray(I);
%1.

Variance2 = 2;
sigma1 = sqrt(Variance2);  % Variance = sigma^2 => sigma = sqrt(2)
G1 = fspecial('gaussian', [5 5], sigma1);
disp('Gaussian filter (σ² = 2):');
disp(G1);

%2.

Variance2 = 1;
sigma2 = sqrt(Variance2);  % Variance = sigma^2 => sigma = sqrt(2)
G2 = fspecial('gaussian', [5 5], sigma2);
disp('Gaussian filter (σ² = 1):');
disp(G2);

%3.
% moothing (blurring): To reduce noise and details in images.
% Low-pass filtering: Attenuates high-frequency components.

%4

DoG = G2 - G1;  % Narrow - Wide
disp('DoG Filter (G(σ=1) - G(σ=√2)) =');
disp(DoG);

%5

profile = DoG(3, :);  % Row at center
plot(profile, '-o');
title('DoG Filter Center Row Profile');
xlabel('Column index');
ylabel('Value');
grid on;

figure;
imshow(DoG/max(max(norm(DoG))))

%additonal
% Apply DoG filter
% filtered_ex3 = imfilter(double(Igray), DoG, 'replicate');
% 
% figure;
% imshow(uint8(filtered_ex3 + 128));  % Shifted for visualization
% title('Exercise 3 - Difference of Gaussians (DoG) Filtered');

clc;
clear;

% Load the image
I = imread('peppers.png');
figure; imshow(I); title('Original peppers image');

% Convert to grayscale for filtering
Igray = rgb2gray(I);

% Define kernels
Gx = [-1 0 1];
Gy = [-1; 0; 1];

% Apply filters
Ix = imfilter(double(Igray), Gx, 'replicate');
Iy = imfilter(double(Igray), Gy, 'replicate');

% Compute magnitude and orientation
magnitude = sqrt(Ix.^2 + Iy.^2);
orientation = atan2d(Iy, Ix);  % in degrees

% Display results
figure;
imshow(uint8(magnitude)); title('Gradient Magnitude');

figure;
imshow((orientation + 180)/360);  % Normalize for display
title('Gradient Orientation (normalized)');


% Apply Laplacian filter
Laplacian = [0 -1 0; -1 4 -1; 0 -1 0];
LapImg = imfilter(double(Igray), Laplacian, 'replicate');

% Detect zero-crossings
ZC = zeros(size(LapImg));
[rows, cols] = size(LapImg);
for i = 2:rows-1
    for j = 2:cols-1
        patch = LapImg(i-1:i+1, j-1:j+1);
        center = patch(2,2);
        if any((patch(:) .* center) < 0)
            ZC(i,j) = 255;  % edge detected
        end
    end
end

% Show result
figure;
imshow(uint8(ZC));
title('Zero Crossings of the Laplacian');

clc;
clear;

% Load image and convert to grayscale
I = imread('peppers.png');
Igray = rgb2gray(I);
imshow(Igray); title('Original Image');

%% === 1. Add Gaussian Noise ===
% Mean = 0, Variance = 0.01 (default)
gauss_noise_low = imnoise(Igray, 'gaussian', 0, 0.01);
gauss_noise_high = imnoise(Igray, 'gaussian', 0, 0.05);

figure;
subplot(1,2,1); imshow(gauss_noise_low); title('Gaussian Noise (low)');
subplot(1,2,2); imshow(gauss_noise_high); title('Gaussian Noise (high)');

% Save for later
imwrite(gauss_noise_low, 'peppers_gauss_low.png');
imwrite(gauss_noise_high, 'peppers_gauss_high.png');

%% === 2. Add Uniform Noise ===
% imnoise doesn't support 'uniform' directly
% So we simulate it manually
uniform_noise_low = im2double(Igray) + (rand(size(Igray)) - 0.5) * 0.1;  % ±0.05
uniform_noise_high = im2double(Igray) + (rand(size(Igray)) - 0.5) * 0.4; % ±0.2

% Clip values to [0,1]
uniform_noise_low = im2uint8(min(max(uniform_noise_low,0),1));
uniform_noise_high = im2uint8(min(max(uniform_noise_high,0),1));

figure;
subplot(1,2,1); imshow(uniform_noise_low); title('Uniform Noise (low)');
subplot(1,2,2); imshow(uniform_noise_high); title('Uniform Noise (high)');

% Save
imwrite(uniform_noise_low, 'peppers_uniform_low.png');
imwrite(uniform_noise_high, 'peppers_uniform_high.png');

%% === 3. Add Salt & Pepper Noise ===
sp_noise_low = imnoise(Igray, 'salt & pepper', 0.01);   % 1% noise
sp_noise_high = imnoise(Igray, 'salt & pepper', 0.1);   % 10% noise

figure;
subplot(1,2,1); imshow(sp_noise_low); title('Salt & Pepper Noise (low)');
subplot(1,2,2); imshow(sp_noise_high); title('Salt & Pepper Noise (high)');

% Save
imwrite(sp_noise_low, 'peppers_sp_low.png');
imwrite(sp_noise_high, 'peppers_sp_high.png');

clc; clear; close all;

%% Load image (grayscale)
I = imread('peppers.png');
I0 = rgb2gray(I);                      % image before filtering
I0 = im2double(I0);

% OPTIONAL: comment this out if you want to use the clean image as I0
I0 = imnoise(I0,'gaussian',0,0.01);    % add mild Gaussian noise for comparison

figure; imshow(I0); title('I_0 (image before filtering)');



%% Helper: SNR function (as defined in the sheet)
snr_metric = @(I0, Ir) 10*log10( sum(Ir(:).^2) / sum( (Ir(:)-I0(:)).^2 + eps ) );

sizes = [3 7 11];
results = [];

for n = sizes
    % --------- Gaussian (sigma from n = 6*sigma + 1) ----------
    sigma = (n-1)/6;
    Ir_gauss = imgaussfilt(I0, sigma, 'FilterSize', n);
    SNR_gauss = snr_metric(I0, Ir_gauss);
    

    % --------- Average (box) ----------
    h_avg = fspecial('average', n);
    Ir_avg = imfilter(I0, h_avg, 'replicate');
    SNR_avg = snr_metric(I0, Ir_avg);

    % --------- Median ----------
    Ir_med = medfilt2(I0, [n n], 'symmetric');
    SNR_med = snr_metric(I0, Ir_med);

    % Store
    results = [results; n, sigma, SNR_gauss, SNR_avg, SNR_med]; %#ok<AGROW>

    % Quick visual grid for this size
    figure('Name',sprintf('n = %d',n));
    montage({I0, Ir_gauss, Ir_avg, Ir_med}, 'Size', [1 4]);
    title(sprintf('n=%d | I_0 | Gaussian(\\sigma=%.3g) | Average | Median', n, sigma));
end

%% Print results table
fprintf('\nSNR results (as defined): I0 = image before filtering\n');
fprintf(' n   sigma      SNR_Gauss   SNR_Avg     SNR_Median\n');
for k = 1:size(results,1)
    fprintf('%2d   %6.3f    %10.3f  %10.3f  %10.3f\n', results(k,1), results(k,2), results(k,3), results(k,4), results(k,5));
end

%% Optional: side-by-side for largest kernel
n = 11; sigma = (n-1)/6;
IrG = imgaussfilt(I0, sigma, 'FilterSize', n);
IrA = imfilter(I0, fspecial('average', n), 'replicate');
IrM = medfilt2(I0, [n n], 'symmetric');
figure; montage({I0, IrG, IrA, IrM}, 'Size',[1 4]);
title('I_0 | Gaussian | Average | Median (n=11)');

clc; clear; close all;

%% Load image (feel free to change)
Irgb  = imread('peppers.png');
I0    = im2double(rgb2gray(Irgb));     % work in double grayscale
figure; imshow(I0); title('Original (gray)');

%% ------------------------------------------------------------
% 1) Sobel gradient: magnitude and orientation
% ------------------------------------------------------------
Sx = fspecial('sobel');   % emphasizes horizontal edges (x-derivative)
Sy = Sx.';                % emphasizes vertical edges (y-derivative)

Ix = imfilter(I0, Sx, 'replicate');
Iy = imfilter(I0, Sy, 'replicate');

mag = hypot(Ix, Iy);                 % sqrt(Ix.^2 + Iy.^2) (stable)
ori = atan2d(Iy, Ix);                % orientation in degrees (-180..180)

figure; imshow(mag,[]); title('Sobel: Gradient magnitude');
figure; imshow((ori+180)/360); colormap(gca,parula); colorbar;
title('Sobel: Gradient orientation (normalized for display)');

% --- Comment:
% High magnitude => strong edges. Orientation gives edge NORMAL direction:
% around 0° means change along +x; ±90° means change along ±y; diagonals in between.

%% ------------------------------------------------------------
% 2) Laplacian 3x3 and zero crossings
% ------------------------------------------------------------
L = [0 -1 0; -1 4 -1; 0 -1 0];        % 4-neighbour Laplacian
Lap = imfilter(I0, L, 'replicate');

% Zero-crossing detector: sign change in a 3x3 neighbourhood
ZC = false(size(Lap));
[H,W] = size(Lap);
for i = 2:H-1
    for j = 2:W-1
        patch  = Lap(i-1:i+1, j-1:j+1);
        c      = patch(2,2);
        if any(patch(:).*c < 0)      % sign change relative to center
            ZC(i,j) = true;
        end
    end
end

figure; imshow(Lap,[]); title('Laplacian response (3\times3)');
figure; imshow(ZC); title('Zero crossings of Laplacian');

% --- Comment:
% Laplacian is direction-agnostic (2nd derivative). Zero crossings
% approximate edge locations, but the operator is noise-sensitive.

%% ------------------------------------------------------------
% 3) LoG (5x5) and DoG (5x5), profiles and zero crossings
% ------------------------------------------------------------
n = 5;
sigma_log = (n-1)/6;                  % rule: n = 6*sigma + 1  => sigma ≈ 0.667
LoG = fspecial('log', [n n], sigma_log);  % Laplacian of Gaussian kernel

% DoG: G(σ1) - G(σ2) with same support (5x5)
sigma1 = 1;                           % narrower
sigma2 = sqrt(2);                     % wider (variance 2)
G1 = fspecial('gaussian', [n n], sigma1);
G2 = fspecial('gaussian', [n n], sigma2);
DoG = G1 - G2;                        % Difference of Gaussians (≈ LoG)

% Plot center-row profiles of each filter
centerRow = ceil(n/2);
figure; 
subplot(1,2,1); plot(LoG(centerRow,:), '-o','LineWidth',1.5); grid on;
title(sprintf('LoG 5\\times5 profile (\\sigma=%.3g)', sigma_log));
xlabel('column'); ylabel('value');

subplot(1,2,2); plot(DoG(centerRow,:), '-o','LineWidth',1.5); grid on;
title('DoG 5\times5 profile (G(\sigma=1) - G(\sigma=\surd2))');
xlabel('column'); ylabel('value');

% Filter image and find zero crossings
LoG_resp = imfilter(I0, LoG, 'replicate');
DoG_resp = imfilter(I0, DoG, 'replicate');

% Reuse zero-crossing detector
zc_fun = @(R) edge(R, 'zerocross');   % MATLAB's LoG-style zero-crossing finder
ZC_LoG = zc_fun(LoG_resp);
ZC_DoG = zc_fun(DoG_resp);

figure; 
subplot(2,2,1); imshow(LoG_resp,[]); title('LoG response');
subplot(2,2,2); imshow(ZC_LoG);      title('LoG zero crossings');
subplot(2,2,3); imshow(DoG_resp,[]); title('DoG response');
subplot(2,2,4); imshow(ZC_DoG);      title('DoG zero crossings');

% --- Comment:
% The center-row profiles of LoG/DoG are biphasic (negative-positive-negative),
% sum ≈ 0. Their zero crossing at the center aligns with edges after smoothing.
% DoG approximates LoG but is cheaper to build from Gaussians.
