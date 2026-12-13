%% Mini-Project 2 - Task 1 figures
% Uses the solution saved by task1.m (task1_solution.mat)
clear all; close all; clc
addpath('utils');                  % auxiliary functions (see utils/)
addpath('utils_prof');             % functions provided by the professor
load('InputDataProject2.mat')
load('task1_solution.mat')            % sP, Solution
nNodes = size(Nodes,1);
T = [T1; T2];  nFlows1 = size(T1,1);
A = linkAvailability(L,12,220);
R = evaluateSolution(nNodes,Links,L,A,T,sP,Solution,nFlows1);

figDir = fullfile(pwd,'figures');
if ~isfolder(figDir), mkdir(figDir); end
plotSolution(Nodes,Links,L,R,'Task 1 - most available paths / pairs of paths', ...
    fullfile(figDir,'task1_links.png'));
plotFlowPaths(Nodes,Links,sP,Solution,T,1:nFlows1,A, ...
    'Task 1 - Service 1: most available path of each flow',fullfile(figDir,'task1_service1.png'));
plotFlowPaths(Nodes,Links,sP,Solution,T,nFlows1+1:size(T,1),A, ...
    'Task 1 - Service 2: most available pair of paths of each flow',fullfile(figDir,'task1_service2.png'));
