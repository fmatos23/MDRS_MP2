function lb = lbEnergy(sol,net)
% lb = lbEnergy(sol,net)
% Lower bound of the energy consumption of a solution, computed WITHOUT
% calcLinkBand1to1: all links in operation are assumed with 100 Gbps (no
% upgrades). Since an upgrade can only increase the energy of a link in
% operation, the true energy of the solution is always >= lb.
% It is used to discard (without computing the link capacities) neighbour
% / candidate solutions that cannot be better than the best one found so
% far, which strongly reduces the running time of each Hill Climbing run.
    active = false(1,net.nLinks);
    for f = 1:net.nFlows
        if sol(f) > 0
            active = active | net.workLinks{f}(sol(f),:);
        end
    end
    lb = 4*sum(~active) + sum(14 + 0.1*net.len(active));
end
