function printResults(R,Links,L)
% printResults(R,Links,L)
% Prints the performance parameters of an evaluated solution (see
% evaluateSolution) in the format used in the report.
    len = L(sub2ind(size(L),Links(:,1),Links(:,2)));
    fprintf('Average availability Service 1 = %.7f\n',R.avgAvail1);
    fprintf('Average availability Service 2 = %.7f\n',R.avgAvail2);
    fprintf('Worst required capacity = %.1f Gbps (feasible = %d)\n',R.maxCap,R.feasible);
    fprintf('Investment cost = %.1f\n',R.invest);
    fprintf('Upgraded links:');
    fprintf(' {%d-%d}',Links(R.upgraded,:)');
    fprintf('\n');
    fprintf('Worst link load = %.1f Gbps\n',R.maxLoad);
    fprintf('Average link load = %.2f Gbps\n',R.avgLoad);
    fprintf('Energy consumption = %.1f\n',R.energy);
    fprintf('Links in sleeping mode:');
    if any(~R.active)
        fprintf(' {%d-%d}',Links(~R.active,:)');
    else
        fprintf(' none');
    end
    fprintf('\n');
    fprintf('\n  Link     Length   Cap(fwd) Cap(bwd)  Load(fwd) Load(bwd)  Upgr  State\n');
    for i = 1:size(Links,1)
        st = 'ON'; if ~R.active(i), st = 'SLEEP'; end
        fprintf('  {%2d-%2d}  %6.1f  %8.1f %8.1f  %9.1f %9.1f    %d   %s\n', ...
            Links(i,1),Links(i,2),len(i),R.Cap(i,3),R.Cap(i,4), ...
            R.Loads(i,3),R.Loads(i,4),R.upgraded(i),st);
    end
end
