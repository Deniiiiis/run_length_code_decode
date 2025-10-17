function rle = myRLEencode(vec)
    rle = [];
    count = 1;
    for i = 2:length(vec)
        if vec(i) == vec(i-1)
            count = count + 1;
        else
            rle = [rle; vec(i-1), count];
            count = 1;
        end
    end
    % Pridaj posledný prvok
    rle = [rle; vec(end), count];
end
