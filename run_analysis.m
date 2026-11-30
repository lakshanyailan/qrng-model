n = 4; trials = 1000;
[tq, wq, sq] = monte_carlo('qrng', trials, n);
[tp, wp, sp] = monte_carlo('prng', trials, n);

winprob_q = histcounts(wq, 0.5:1:n+0.5) / trials
winprob_p = histcounts(wp, 0.5:1:n+0.5) / trials

fprintf('QRNG  avg %.0f  best %d  worst %d\n', mean(sq), min(sq), max(sq));
fprintf('PRNG  avg %.0f  best %d  worst %d\n', mean(sp), min(sp), max(sp));

[chi_q, p_q] = chi_square_test(tq, n);
[chi_p, p_p] = chi_square_test(tp, n);
fprintf('Winner uniformity - QRNG: chi2 %.2f, p %.3f\n', chi_q, p_q);
fprintf('Winner uniformity - PRNG: chi2 %.2f, p %.3f\n', chi_p, p_p);