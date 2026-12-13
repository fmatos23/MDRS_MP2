%% Mini-Project 2 - Task 3
% Minimization of the investment cost (link upgrades from 100 to 200 Gbps)
% with a Multi Start Hill Climbing algorithm with initial Greedy Randomized
% solutions, for k = 6, 12 and 20 candidate paths (pairs of paths).
% Requires candidates_k<k>.mat (run computeCandidates.m first).
close all; clc
if ~exist('timeLimit','var'), timeLimit = 60; end   % runtime limit (s)
addpath('utils');                  % auxiliary functions (see utils/)
addpath('utils_prof');             % functions provided by the professor
load('InputDataProject2.mat')
A = linkAvailability(L,12,220);
nFlows1 = size(T1,1);
T = [T1; T2];

kValues = [6 12 20];
figDir = fullfile(pwd,'figures');
if ~isfolder(figDir), mkdir(figDir); end

results = struct();
for k = kValues
    load(sprintf('candidates_k%d.mat',k));          % sP, nSP
    net = buildNet(Nodes,Links,L,T1,T2,sP,nSP);
    rng(2026);                                       % reproducibility
    % Same MSHC function of Task 2, now with the investment objective
    % (no lower bound pruning: see objInvest/report)
    [bestSol,bestObj,nRuns,bestTime,runObjs] = MSHC(net,@objInvest,timeLimit);

    R = evaluateSolution(net.nNodes,Links,L,A,T,sP,bestSol,nFlows1);
    fprintf('\n=========== TASK 3 - k = %d ===========\n',k);
    printResults(R,Links,L);
    fprintf('Running time of the best solution = %.2f s\n',bestTime);
    fprintf('Number of Hill Climbing runs = %d\n',nRuns);
    feasibleRuns = runObjs(runObjs < 1e5);
    fprintf('Investment of the HC runs: best = %.1f, average = %.1f, worst = %.1f (%d feasible runs)\n', ...
        min(feasibleRuns),mean(feasibleRuns),max(feasibleRuns),length(feasibleRuns));
    fprintf('Number of upgraded links of the best solution = %d\n',sum(R.upgraded));
    fprintf('Selected candidate of each flow: %s\n',num2str(bestSol));

    results.(sprintf('k%d',k)) = struct('R',R,'sol',bestSol,'sP',{sP}, ...
        'nRuns',nRuns,'bestTime',bestTime,'runObjs',runObjs);
    plotSolution(Nodes,Links,L,R,sprintf('Task 3 - minimum investment cost (k = %d)',k), ...
        fullfile(figDir,sprintf('task3_k%d_links.png',k)));
end
save('task3_results.mat','results');
