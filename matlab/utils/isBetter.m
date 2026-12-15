function b = isBetter(a,c)
% True if a is better than c: compares the first value and, if equal,
% the second one (tie-breaker).
    tol = 1e-9;
    b = a(1) < c(1) - tol || (abs(a(1)-c(1)) <= tol && a(2) < c(2) - tol);
end
