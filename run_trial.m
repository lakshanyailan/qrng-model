function [winner, steps] = run_trial(target, n, total)
    if nargin < 3
        total = 1000000;
    end
    ranges = split_range(total, n);
    winner = find(target >= ranges(:,1) & target <= ranges(:,2));
    [found, steps] = sequential_search(ranges(winner,1), ranges(winner,2), target);
end