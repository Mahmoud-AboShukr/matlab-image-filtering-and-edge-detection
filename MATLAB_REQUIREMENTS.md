# MATLAB Requirements

## Software
- MATLAB R2022b or later recommended

## Required Toolboxes
- Image Processing Toolbox

## Input Files
The following file is expected in the working directory:

- `peppers.png`

## Generated Output Files
The script may generate and save noisy image variants such as:

- `peppers_gauss_low.png`
- `peppers_gauss_high.png`
- `peppers_uniform_low.png`
- `peppers_uniform_high.png`
- `peppers_sp_low.png`
- `peppers_sp_high.png`

## MATLAB Functions Used
This project relies on built-in MATLAB functions including:

- `conv`
- `conv2`
- `imshow`
- `imread`
- `rgb2gray`
- `fspecial`
- `imfilter`
- `imgaussfilt`
- `imhist`
- `imnoise`
- `imwrite`
- `medfilt2`
- `montage`
- `edge`
- `atan2d`
- `hypot`

## Notes
- No external MATLAB packages are required.
- The project uses standard image processing functions typically available in a MATLAB + Image Processing Toolbox setup.
- Saved noisy images do not need to be version-controlled unless you want to include example outputs in the repository.
