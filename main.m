clc; clear;

imageFiles = {'cameraman.tif', 'coins.png', 'rice.png', 'pout.tif', 'liftingbody.png'};

for i = 1:length(imageFiles)
    img = imread(imageFiles{i});
    img = im2uint8(img); 
    [rows, cols] = size(img);

    imgVector = img(:);

    rle = myRLEencode(imgVector);

    decodedVector = myRLEdecode(rle);

    decodedImage = reshape(decodedVector, rows, cols);

    isIdentical = isequal(img, decodedImage);
    fprintf('Obrázok %s – dekódovanie správne: %d\n', imageFiles{i}, isIdentical);

    figure('Name', imageFiles{i});
    subplot(1,2,1); imshow(img); title('Originál');
    subplot(1,2,2); imshow(decodedImage); title('Po dekódovaní');
end
