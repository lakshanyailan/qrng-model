function targets = generate_qrng_numbers(alpha, beta, count)
    BITS_PER_NUMBER = 20;
    BITS_PER_DRAW = 200;

    [p0, p1] = born_probabilities(alpha, beta);

    targets = zeros(1, count);
    for i = 1:count
         bitstream = generate_bitstream(p0, BITS_PER_DRAW);
         targets(i) = bits_to_integer(bitstream, BITS_PER_NUMBER);
    end
end