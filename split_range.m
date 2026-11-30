function ranges = split_range(total, n)
    chunk = floor(total / n);
    ranges = zeros(n, 2);
    for i = 1:n
        ranges(i, 1) = (i - 1) * chunk + 1;
        ranges(i, 2) = i * chunk;
    end
    ranges(n, 2) = total;
end