function [sP,nSP] = buildCandidates(L,T1,T2,k)
% k shortest paths (Service 1) and k shortest pairs of paths (Service 2).
% sP{1,f} = service paths, sP{2,f} = backup paths (empty in Service 1).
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
