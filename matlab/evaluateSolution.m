function R = evaluateSolution(nNodes,Links,L,A,T,sP,Solution,nFlows1)
% R = evaluateSolution(nNodes,Links,L,A,T,sP,Solution,nFlows1)
%
% Evaluates a traffic engineering solution of the network with the two
% services (Service 1 = single path; Service 2 = pair of paths with 1:1).
%
% INPUT:
%   nNodes   - number of nodes
%   Links    - nLinks x 2 matrix with the end nodes of each link
%   L        - nNodes x nNodes matrix with link lengths (inf if no link)
%   A        - nNodes x nNodes matrix with link availabilities
%   T        - matrix [T1; T2] with all flows (Service 1 flows first)
%   sP       - 2 x nFlows cell array: sP{1,f}{i} is the (service) path i of
%              flow f and sP{2,f}{i} its backup path (empty for Service 1)
%   Solution - 1 x nFlows vector with the index of the selected path (pair)
%   nFlows1  - number of flows of Service 1 (first rows of T)
%
% OUTPUT: structure R with fields
%   Cap        - [Links capFwd capBwd]: capacity required in each direction
%                (all single link failures, 1:1 protection)
%   Loads      - [Links loadFwd loadBwd]: link loads with no failures
%   maxLoad, avgLoad - worst and average link load (no failures)
%   maxCap     - worst required capacity among all links/directions
%   feasible   - true if no link requires more than 200 Gbps
%   upgraded   - logical vector of links upgraded to 200 Gbps
%   invest     - investment cost of the upgrades
%   active     - logical vector of links in operation (not sleeping)
%   energy     - total energy consumption of all links
%   avail      - 1 x nFlows vector with the availability of each flow
%   avgAvail1, avgAvail2 - average availability of Service 1 and Service 2

    nFlows = size(T,1);
    nLinks = size(Links,1);
    len    = L(sub2ind(size(L),Links(:,1),Links(:,2)));   % length of each link

    % --- Required capacity (working + backup paths under single link failures)
    R.Cap = calcLinkBand1to1(nNodes,Links,T,sP,Solution);
    R.maxCap = max(max(R.Cap(:,3:4)));

    % --- Link loads with no failures: same function with no backup paths
    sPw = sP;
    sPw(2,:) = {{}};
    R.Loads   = calcLinkBand1to1(nNodes,Links,T,sPw,Solution);
    R.maxLoad = max(max(R.Loads(:,3:4)));
    R.avgLoad = mean(mean(R.Loads(:,3:4)));

    % --- Upgrades and investment cost
    linkCap    = max(R.Cap(:,3:4),[],2);       % capacity needed by each link
    R.feasible = all(linkCap <= 200 + 1e-9);
    R.upgraded = linkCap > 100 + 1e-9;
    R.invest   = sum(500 + 0.5*len(R.upgraded));

    % --- Links in operation: belong to a path of Service 1 or to a service
    %     path of Service 2 (i.e., to any working path)
    used = false(nNodes);
    for f = 1:nFlows
        path = sP{1,f}{Solution(f)};
        for j = 2:length(path)
            used(path(j-1),path(j)) = true;
            used(path(j),path(j-1)) = true;
        end
    end
    R.active = used(sub2ind(size(used),Links(:,1),Links(:,2)));

    % --- Energy consumption
    E = 4*ones(nLinks,1);                                   % sleeping mode
    on100 = R.active & ~R.upgraded;
    on200 = R.active &  R.upgraded;
    E(on100) = 14 + 0.1*len(on100);
    E(on200) = 20 + 0.2*len(on200);
    R.energy = sum(E);

    % --- Availability of each flow
    R.avail = zeros(1,nFlows);
    for f = 1:nFlows
        a1 = pathAvailability(sP{1,f}{Solution(f)},A);
        if isempty(sP{2,f})
            R.avail(f) = a1;
        else
            a2 = pathAvailability(sP{2,f}{Solution(f)},A);
            R.avail(f) = 1 - (1-a1)*(1-a2);     % link disjoint paths in parallel
        end
    end
    R.avgAvail1 = mean(R.avail(1:nFlows1));
    R.avgAvail2 = mean(R.avail(nFlows1+1:end));
end
