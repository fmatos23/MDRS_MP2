function [bestSol,bestObj,nRuns,bestTime,runObjs] = MSHC(net,objFun,timeLimit,lbFun)
% Multi Start Hill Climbing: repeats Greedy Randomized + Hill Climbing
% until timeLimit and keeps the best solution.
    if nargin < 4, lbFun = []; end
    t = tic;
    bestObj  = [inf inf];
    bestSol  = [];
    bestTime = 0;
    nRuns    = 0;
    runObjs  = [];
    while toc(t) < timeLimit
        sol = greedyRandomized(net,objFun,lbFun);
        [sol,obj] = hillClimbing(sol,net,objFun,t,timeLimit,lbFun);
        nRuns = nRuns + 1;
        runObjs(nRuns) = obj(1); %#ok<AGROW>
        if isBetter(obj,bestObj)
            bestSol  = sol;
            bestObj  = obj;
            bestTime = toc(t);
        end
    end
end
