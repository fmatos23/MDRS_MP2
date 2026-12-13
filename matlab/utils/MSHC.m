function [bestSol,bestObj,nRuns,bestTime,runObjs] = MSHC(net,objFun,timeLimit,lbFun)
% [bestSol,bestObj,nRuns,bestTime,runObjs] = MSHC(net,objFun,timeLimit,lbFun)
% Multi Start Hill Climbing with initial Greedy Randomized solutions
% (slide 54 of Module 6):
%       repeat
%           z = GreedyRandomized()
%           x = HillClimbing(z)
%           if F(x) better than F(xbest): xbest = x
%       until runtime >= timeLimit
% INPUT:
%   net       - network data and candidate paths (see buildNet)
%   objFun    - handle to the objective function: obj = objFun(sol,net)
%               (e.g., @objEnergy for Task 2, @objInvest for Task 3)
%   timeLimit - stopping criterion: runtime limit in seconds
%   lbFun     - (optional) handle to a lower bound of the primary objective
%               used to prune candidates/neighbours (e.g., @lbEnergy)
% OUTPUT:
%   bestSol  - best solution found (candidate index of each flow)
%   bestObj  - objective vector of the best solution
%   nRuns    - number of Hill Climbing runs
%   bestTime - running time (s) at which the best solution was found
%   runObjs  - primary objective value of the solution of each run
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
