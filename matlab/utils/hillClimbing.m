function [sol,obj] = hillClimbing(sol,net,objFun,tStart,timeLimit,lbFun)
% Hill Climbing (best neighbour): moves to the best neighbour (one flow
% changed) until no neighbour is better or the time is over.
    if nargin < 6, lbFun = []; end
    obj = objFun(sol,net);
    improved = true;
    while improved && toc(tStart) < timeLimit
        bestNObj = obj;
        bestF = 0;  bestI = 0;
        for f = 1:net.nFlows
            current = sol(f);
            for i = 1:net.nSP(f)
                if i == current, continue; end
                sol(f) = i;
                if ~isempty(lbFun) && lbFun(sol,net) > bestNObj(1) + 1e-9
                    continue;          % skip: cannot be better
                end
                nObj = objFun(sol,net);
                if isBetter(nObj,bestNObj)
                    bestNObj = nObj;
                    bestF = f;  bestI = i;
                end
            end
            sol(f) = current;
        end
        if bestF > 0                   % move to the best neighbour
            sol(bestF) = bestI;
            obj = bestNObj;
        else                           % local optimum
            improved = false;
        end
    end
end
