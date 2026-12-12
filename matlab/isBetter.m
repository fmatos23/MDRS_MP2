function b = isBetter(a,c)
% b = isBetter(a,c)
% True if objective vector a is strictly better (lower) than c in
% lexicographic order: first the primary value and, if equal, the secondary.
    tol = 1e-9;
    b = a(1) < c(1) - tol || (abs(a(1)-c(1)) <= tol && a(2) < c(2) - tol);
end
