timing_experiment;
timing = results;

n = 4; trials = 100; total = 1000000; big = 5000;
out = 'maths_ct_results.xlsx';
if exist(out, 'file'), delete(out); end

[tq, wq, sq] = monte_carlo('qrng', trials, n);
[tp, wp, sp] = monte_carlo('prng', trials, n);
dq = generate_qrng_numbers(1/sqrt(2), 1/sqrt(2), big);
dp = randi([1 total], 1, big);

[mq, vq] = basic_stats(dq);          [mp, vp] = basic_stats(dp);
[cq, pq] = chi_square_test(dq, 10);  [cp, pp] = chi_square_test(dp, 10);
[cwq, pwq] = chi_square_test(tq, n); [cwp, pwp] = chi_square_test(tp, n);
winprob_q = histcounts(wq, 0.5:1:n+0.5) / trials;
winprob_p = histcounts(wp, 0.5:1:n+0.5) / trials;

Inputs = table(["Search space"; "Computers"; "Trials per source"; "Validation sample size"], ...
    [total; n; trials; big], 'VariableNames', {'Parameter', 'Value'});
writetable(Inputs, out, 'Sheet', 'Inputs');

ranges = split_range(total, n);
Work = table((1:n)', ranges(:,1), ranges(:,2), ranges(:,2) - ranges(:,1) + 1, ...
    'VariableNames', {'Computer', 'Start', 'End', 'NumbersAssigned'});
writetable(Work, out, 'Sheet', 'Work_Distribution');

Res = table((1:trials)', tq', wq', sq', tp', wp', sp', 'VariableNames', ...
    {'Trial', 'QRNG_Target', 'QRNG_Winner', 'QRNG_Steps', 'PRNG_Target', 'PRNG_Winner', 'PRNG_Steps'});
writetable(Res, out, 'Sheet', 'Results');

Stats = table(["QRNG"; "PRNG"], [mq; mp], [vq; vp], [cq; cp], [pq; pp], [cwq; cwp], [pwq; pwp], ...
    'VariableNames', {'Source', 'Mean', 'Variance', 'ChiSq_Uniformity', 'p_Uniformity', 'ChiSq_Winner', 'p_Winner'});
writetable(Stats, out, 'Sheet', 'Statistics');

WP = table((1:n)', winprob_q', winprob_p', 'VariableNames', {'Computer', 'QRNG_WinProb', 'PRNG_WinProb'});
writetable(WP, out, 'Sheet', 'Win_Probability');
writetable(timing, out, 'Sheet', 'Timing');

figure; bar(1:n, [winprob_q' winprob_p']); yline(1/n, '--');
legend('QRNG', 'PRNG', 'Ideal 0.25'); xlabel('Computer'); ylabel('Win probability');
title('Win probability per computer');
saveas(gcf, 'win_probability.png');

figure; plot(timing.Size, timing.AvgSteps, '-o', timing.Size, timing.Theory, '--');
legend('Measured', 'Theory: size / (2n)'); xlabel('Search space size'); ylabel('Average steps');
title('Search effort vs search-space size');
saveas(gcf, 'timing_vs_size.png');

disp('Done: maths_ct_results.xlsx and two PNG plots written to the current folder.')