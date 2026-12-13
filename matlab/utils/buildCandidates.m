function [sP,nSP] = buildCandidates(L,T1,T2,k)
% [sP,nSP] = buildCandidates(L,T1,T2,k)
% Computes the candidate routing paths of all flows:
%   - Service 1: the k shortest length paths (kShortestPath)
%   - Service 2: the k shortest length pairs of link disjoint paths
%                (kShortestPathPairs); in each pair, the first (shortest)
%                path is the service path and the second one the backup path
% OUTPUT:
%   sP  - 2 x nFlows cell array (flows of T1 first, then flows of T2):
%         sP{1,f}{i} = (service) path of candidate i of flow f
%         sP{2,f}{i} = backup path of candidate i of flow f ({} in Service 1)
%   nSP - 1 x nFlows vector with the number of candidates of each flow
    nFlows1 = size(T1,1);
    nFlows2 = size(T2,1);
    nFlows  = nFlows1 + nFlows2;
    sP  = cell(2,nFlows);
    nSP = zeros(1,nFlows);
    for f = 1:nFlows1
        [paths,cost] = kShortestPath(L,T1(f,1),T1(f,2),k);
        sP{1,f} = paths;
        sP{2,f} = {};
        nSP(f)  = length(cost);
    end
    for f = 1:nFlows2
        [first,second,cost] = kShortestPathPairs(L,T2(f,1),T2(f,2),k);
        sP{1,nFlows1+f} = first;
        sP{2,nFlows1+f} = second;
        nSP(nFlows1+f)  = length(cost);
    end
end
