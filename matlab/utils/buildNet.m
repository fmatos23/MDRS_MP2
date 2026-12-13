function net = buildNet(Nodes,Links,L,T1,T2,sP,nSP)
% net = buildNet(Nodes,Links,L,T1,T2,sP,nSP)
% Packs all the data needed by the optimization algorithms into a
% structure and pre-computes, for each candidate of each flow, the set of
% links of its (service) path. This pre-computation allows determining the
% links in operation of a solution without going through the paths again.
    net.nNodes  = size(Nodes,1);
    net.Links   = Links;
    net.nLinks  = size(Links,1);
    net.T       = [T1; T2];
    net.nFlows1 = size(T1,1);
    net.nFlows  = size(net.T,1);
    net.sP      = sP;
    net.nSP     = nSP;
    net.len     = L(sub2ind(size(L),Links(:,1),Links(:,2)))';   % 1 x nLinks
    % linkIdx(i,j) = index of the link between nodes i and j
    linkIdx = zeros(net.nNodes);
    for l = 1:net.nLinks
        linkIdx(Links(l,1),Links(l,2)) = l;
        linkIdx(Links(l,2),Links(l,1)) = l;
    end
    net.linkIdx = linkIdx;
    % workLinks{f}(i,:) = logical vector of the links of the (service) path
    %                     of candidate i of flow f
    net.workLinks = cell(1,net.nFlows);
    for f = 1:net.nFlows
        W = false(nSP(f),net.nLinks);
        for i = 1:nSP(f)
            p = sP{1,f}{i};
            W(i,linkIdx(sub2ind(size(linkIdx),p(1:end-1),p(2:end)))) = true;
        end
        net.workLinks{f} = W;
    end
end
