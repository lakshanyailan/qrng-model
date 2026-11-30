function outcome = measure_qubit(p0)
r = rand();
    if r < p0
        outcome = 0;
    else
        outcome = 1;
    end
end  