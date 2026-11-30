function [p0, p1] = born_probabilities(alpha, beta)
    p0 = alpha^2;
    p1 = beta^2;

    if abs((p1 + p0) - 1) > 1e-10
     disp('error: probabilities do not sum to one');
    end
end
