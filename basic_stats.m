function [m, v] = basic_stats(data)
    m = mean(data);
    v = var(data, 1);
end