reps = 30; rej_q = 0; rej_p = 0;
for r = 1:reps
    [~, p1] = chi_square_test(generate_qrng_numbers(1/sqrt(2), 1/sqrt(2), 5000), 10);
    [~, p2] = chi_square_test(randi([1 1000000], 1, 5000), 10);
    rej_q = rej_q + (p1 < 0.05);
    rej_p = rej_p + (p2 < 0.05);
end
fprintf('QRNG rejected %d of %d, PRNG rejected %d of %d\n', rej_q, reps, rej_p, reps);