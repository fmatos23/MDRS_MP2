function obj = objInvest(sol,net)
% obj = objInvest(sol,net)
% Objective function of Task 3 (minimize the investment cost).
% sol(f) = index of the candidate of flow f (0 if flow f is not yet routed,
% which happens in the partial solutions built by the greedy algorithm).
%
% OUTPUT: obj = [primary secondary], compared lexicographically (isBetter):
%   primary   - investment cost, i.e., sum of 500 + 0.5*length over the
%               links that require more than 100 Gbps (upgraded to 200 Gbps),
%               if the solution is feasible (no link requires more than
%               200 Gbps); otherwise, a large penalty (1e5) plus the
%               capacity in excess of 200 Gbps, so that any feasible
%               solution is better than any infeasible one
%   secondary - total capacity in excess of 100 Gbps over all links
%               (tie-breaker): the investment cost only changes when the
%               required capacity of a link crosses 100 Gbps, so many
%               neighbours have the same cost (a "plateau"); among them, the
%               Hill Climbing moves to the one that brings the upgraded links
%               closer to 100 Gbps, i.e., closer to removing an upgrade

    % Required capacity on each direction of each link (mandatory function)
    Cap = calcLinkBand1to1(net.nNodes,net.Links,net.T,net.sP,sol);
    linkCap = max(Cap(:,3),Cap(:,4))';            % 1 x nLinks
    excess200 = sum(max(0,linkCap-200));          % > 0 means infeasible
    excess100 = sum(max(0,linkCap-100));          % capacity above 100 Gbps

    upgraded = linkCap > 100 + 1e-9;
    invest   = sum(500 + 0.5*net.len(upgraded));

    if excess200 > 1e-9
        obj = [1e5 + 100*excess200, excess100];
    else
        obj = [invest, excess100];
    end
end
