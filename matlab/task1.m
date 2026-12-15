%% Mini-Project 2 - Task 1
% All flows of Service 1 routed through the most available path and all
% flows of Service 2 routed through the most available pair of link
% disjoint paths (1:1 protection).
clear all
close all
clc

addpath('utils');                  % auxiliary functions (see utils/)
addpath('utils_prof');             % functions provided by the professor
load('InputDataProject2.mat')
nNodes  = size(Nodes,1);
nLinks  = size(Links,1);
nFlows1 = size(T1,1);
nFlows2 = size(T2,1);
T       = [T1; T2];          % Service 1 flows first, then Service 2 flows
nFlows  = nFlows1 + nFlows2;

plotGraph(Nodes,Links,1);

% Link availability (Vasseur et al. model with MTTR = 12 h and CC = 220 km)
MTTR = 12; % tempo medio que um cabo fica avariado 12h
CC   = 220; %comprimento de cabo que em media é cortado uma vez por ano
A    = linkAvailability(L,MTTR,CC); %guarda na matriz A a disponibilidade de todos os cabos

% "Length" of each link = -log(availability): the k-th shortest path with
% these costs is the k-th most available path
Cav = -log(A); %custo de disponibilidade

% sP{1,f}{1}: (service) path of flow f; sP{2,f}{1}: backup path of flow f
sP = cell(2,nFlows); %tabela onde vão ser guardados os caminhos de cada fluxo

%% Service 1: most available path of each flow
fprintf('Service 1 - most available paths:\n');
for f = 1:nFlows1
    [path,cost] = kShortestPath(Cav,T(f,1),T(f,2),1);
    sP{1,f} = path;
    sP{2,f} = {};                       % no backup path in Service 1
    fprintf('  Flow %2d (%2d->%2d): avail. = %.7f  Path = %s\n', ...
        f,T(f,1),T(f,2),exp(-cost),num2str(path{1}));
end

%% Service 2: most available pair of link disjoint paths of each flow
% kShortestPathPairs orders pairs by the sum of the costs of both paths
% (i.e., by the product of their availabilities), which is not the 1:1 pair
% availability 1-(1-a1)(1-a2). So, all pairs are generated (k = inf) and
% the one with the highest pair availability is selected. The most
% available path of the pair is used as service path.
fprintf('\nService 2 - most available pairs of paths:\n');
for f = nFlows1+1:nFlows
    [p1,p2] = kShortestPathPairs(Cav,T(f,1),T(f,2),inf);
    best = -1;
    for i = 1:length(p1)
        a1 = pathAvailability(p1{i},A);
        a2 = pathAvailability(p2{i},A);
        ap = 1 - (1-a1)*(1-a2);
        if ap > best
            best = ap;
            if a1 >= a2
                sP{1,f} = p1(i);   sP{2,f} = p2(i);
            else
                sP{1,f} = p2(i);   sP{2,f} = p1(i);
            end
        end
    end
    fprintf('  Flow %2d (%2d->%2d): avail. = %.9f  Service path: %s\n', ...
        f-nFlows1,T(f,1),T(f,2),best,num2str(sP{1,f}{1}));
    fprintf('                                            Backup path:  %s\n', ...
        num2str(sP{2,f}{1}));
end

Solution = ones(1,nFlows);      % one candidate path (pair) per flow
save('task1_solution.mat','sP','Solution');

%% Evaluation of the solution (1.a - 1.d)
R = evaluateSolution(nNodes,Links,L,A,T,sP,Solution,nFlows1);
fprintf('\n=========== TASK 1 RESULTS ===========\n');
printResults(R,Links,L);
