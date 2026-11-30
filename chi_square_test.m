function [chi2, p] = chi_square_test(data, k)
    data = data(:);
    edges = linspace(0.5, 1000000.5, k + 1);
    observed = histcounts(data, edges);
    expected = numel(data) / k * ones(1, k);
    chi2 = sum((observed - expected).^2 ./ expected);
    p = gammainc(chi2 / 2, (k - 1) / 2, 'upper');
end
