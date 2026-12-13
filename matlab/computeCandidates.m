%% Pre-computation of the candidate paths (used by Tasks 2 and 3)
% For k = 6, 12 and 20: k shortest length paths for each flow of Service 1
% and k shortest length pairs of link disjoint paths for each flow of
% Service 2. Saved in candidates_k<k>.mat (variables sP and nSP).
clear all; clc
addpath('utils');                  % auxiliary functions (see utils/)
addpath('utils_prof');             % functions provided by the professor
load('InputDataProject2.mat')
for k = [6 12 20]
    tic;
    [sP,nSP] = buildCandidates(L,T1,T2,k);
    save(sprintf('candidates_k%d.mat',k),'sP','nSP');
    fprintf('k = %2d: candidates computed in %.1f s (min %d, max %d per flow)\n', ...
        k,toc,min(nSP),max(nSP));
end
