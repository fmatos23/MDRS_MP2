function obj = objInvest(sol,net)
% Objective function of Task 3: investment cost of a solution.
% Returns obj = [cost, tie-breaker] (compared with isBetter).

    % Required capacity of each link (provided function)
    Cap = calcLinkBand1to1(net.nNodes,net.Links,net.T,net.sP,sol);
    linkCap = max(Cap(:,3),Cap(:,4))';            % worst direction of each link
    excess200 = sum(max(0,linkCap-200));          % > 0 means infeasible
    excess100 = sum(max(0,linkCap-100));          % tie-breaker

    % Cost of the links upgraded to 200 Gbps
    upgraded = linkCap > 100 + 1e-9;
    invest   = sum(500 + 0.5*net.len(upgraded));

    if excess200 > 1e-9
        obj = [1e5 + 100*excess200, excess100];   % penalty: infeasible
    else
        obj = [invest, excess100];
    end
end
