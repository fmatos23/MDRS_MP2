function obj = objEnergy(sol,net)
% Objective function of Task 2: energy consumption of a solution.
% Returns obj = [energy, total capacity] (compared with isBetter).

    % Required capacity of each link (provided function)
    Cap = calcLinkBand1to1(net.nNodes,net.Links,net.T,net.sP,sol);
    linkCap = max(Cap(:,3),Cap(:,4))';            % worst direction of each link
    excess  = sum(max(0,linkCap-200));

    % Links in operation (service paths)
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
