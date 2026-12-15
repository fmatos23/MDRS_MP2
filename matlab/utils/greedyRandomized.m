function sol = greedyRandomized(net,objFun,lbFun)
% Greedy Randomized: flows in random order; each one gets the best
% candidate given the previous ones (ties broken at random).
    if nargin < 3, lbFun = []; end
    sol = zeros(1,net.nFlows);                 % 0 = flow not yet routed
    for f = randperm(net.nFlows)
        bestObj = [inf inf];
        bestCand = [];
        for i = 1:net.nSP(f)
            sol(f) = i;
            if ~isempty(lbFun) && lbFun(sol,net) > bestObj(1) + 1e-9
                continue;              % skip: cannot be better
            end
            obj = objFun(sol,net);
            if isBetter(obj,bestObj)
                bestObj  = obj;
                bestCand = i;
            elseif ~isBetter(bestObj,obj)      % tie
                bestCand(end+1) = i; %#ok<AGROW>
            end
        end
        sol(f) = bestCand(randi(length(bestCand)));
    end
end
