function vec = myRLEdecode(rle)
    vec = [];
    for i = 1:size(rle,1)
        value = rle(i,1);
        count = rle(i,2);
        vec = [vec; repmat(value, count, 1)];
    end
end
