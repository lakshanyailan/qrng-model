function [found, checks] = sequential_search(first, last, target)
    found = false; checks = 0;
    for x = first:last
       checks = checks + 1;
        if x == target
            found = true; break;
        end
    end
end