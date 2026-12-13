function sol = greedyRandomized(net,objFun,lbFun)
% sol = greedyRandomized(net,objFun,lbFun)
% Builds a solution with the Greedy Randomized strategy (1st alternative of
% slide 18 of Module 6): the flows are taken in a random order and each
% flow is assigned the candidate that, together with the candidates
% already assigned to the previous flows, gives the best objective value.
% Ties between candidates are broken at random (more diversity among the
% initial solutions of the Multi Start algorithm).
% Optional lbFun: lower bound used to discard candidates that cannot be
% better than the best candidate found so far (see hillClimbing).
    if nargin < 3, lbFun = []; end
    sol = zeros(1,net.nFlows);                 % 0 = flow not yet routed
    for f = randperm(net.nFlows)
        bestObj = [inf inf];
        bestCand = [];
        for i = 1:net.nSP(f)
            sol(f) = i;
            if ~isempty(lbFun) && lbFun(sol,net) > bestObj(1) + 1e-9
                continue;              % pruned: cannot beat the best candidate
            end
            obj = objFun(sol,net);
            if isBetter(obj,bestObj)
                bestObj  = obj;
                bestCand = i;
            elseif ~isBetter(bestObj,obj)      % tie: keep all tied candidates
                bestCand(end+1) = i; %#ok<AGROW>
            end
        end
        sol(f) = bestCand(randi(length(bestCand)));
    end
end
