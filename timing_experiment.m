n = 4;
sizes = [10000 50000 100000 250000 500000 1000000];
trials = 200;
avg_steps = zeros(1, length(sizes));
avg_time = zeros(1, length(sizes));
theory = sizes / (2 * n);

for k = 1:length(sizes)
    total = sizes(k);
    targets = randi([1 total], 1, trials);
    steps = zeros(1, trials);
    tic;
    for t = 1:trials
        [~, steps(t)] = run_trial(targets(t), n, total);
    end
    avg_time(k) = toc / trials;
    avg_steps(k) = mean(steps);
end

results = table(sizes', avg_steps', theory', avg_time', ...
    'VariableNames', {'Size', 'AvgSteps', 'Theory', 'AvgSeconds'})