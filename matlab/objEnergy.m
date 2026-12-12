function obj = objEnergy(sol,net)
% obj = objEnergy(sol,net)
% Objective function of Task 2 (minimize the energy consumption of links).
% sol(f) = index of the candidate of flow f (0 if flow f is not yet routed,
% which happens in the partial solutions built by the greedy algorithm).
%
% OUTPUT: obj = [primary secondary], compared lexicographically:
%   primary   - energy consumption of the links if the solution is feasible
%               (no link requires more than 200 Gbps); otherwise, a large
%               penalty (1e5) plus the capacity in excess, so that any
%               feasible solution is better than any infeasible one and,
%               among infeasible ones, those closer to feasibility are better
%   secondary - total capacity required in all links (tie-breaker): among
%               solutions with the same energy, prefers the one using less
%               resources, i.e., with more spare capacity to accommodate
%               future changes (and to remove upgrades in later moves)

    % Required capacity on each direction of each link (mandatory function)
    Cap = calcLinkBand1to1(net.nNodes,net.Links,net.T,net.sP,sol);
    linkCap = max(Cap(:,3),Cap(:,4))';            % 1 x nLinks
    excess  = sum(max(0,linkCap-200));

    % Links in operation: those of the (service) paths of the routed flows
    active = false(1,net.nLinks);
    for f = 1:net.nFlows
        if sol(f) > 0
            active = active | net.workLinks{f}(sol(f),:);
        end
    end
    upgraded = linkCap > 100;

    E = 4*ones(1,net.nLinks);                     % sleeping links
    on100 = active & ~upgraded;
    on200 = active &  upgraded;
    E(on100) = 14 + 0.1*net.len(on100);
    E(on200) = 20 + 0.2*net.len(on200);
    energy = sum(E);

    if excess > 0
        obj = [1e5 + 100*excess, sum(linkCap)];
    else
        obj = [energy, sum(linkCap)];
    end
end
