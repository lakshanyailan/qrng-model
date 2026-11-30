function [targets, winners, steps] = monte_carlo(source, trials, n)
    if strcmp(source, 'qrng')
        targets = generate_qrng_numbers(1/sqrt(2), 1/sqrt(2), trials);
    else
        targets = randi([1 1000000], 1, trials);
    end
    winners = zeros(1, trials);
    steps = zeros(1, trials);
    for t = 1:trials
        [winners(t), steps(t)] = run_trial(targets(t), n);
    end
 end