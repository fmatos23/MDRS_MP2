function [sol,obj] = hillClimbing(sol,net,objFun,tStart,timeLimit,lbFun)
% [sol,obj] = hillClimbing(sol,net,objFun,tStart,timeLimit,lbFun)
% Hill Climbing with the best neighbour move variant (slides 29-31 of
% Module 6). The neighbours of a solution are all solutions that differ in
% the candidate of a single flow (sum of (nSP(f)-1) neighbours).
% At each iteration all neighbours are evaluated and the algorithm moves to
% the best one if it is better than the current solution; otherwise, the
% current solution is a local optimum and the algorithm stops.
% The search is also stopped if the runtime limit of the Multi Start
% algorithm is reached (tStart = tic of the Multi Start algorithm).
% Optional lbFun: handle to a lower bound of the primary objective; a
% neighbour whose lower bound is worse than the best neighbour found so far
% is discarded without being evaluated by objFun (it cannot be better).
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
                    continue;          % pruned: cannot beat the best neighbour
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
