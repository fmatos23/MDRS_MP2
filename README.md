# MDRS – Mini-Project 2: Traffic Engineering of Telecommunication Networks

MATLAB implementation of Mini-Project 2 of *Modelação e Desempenho de Redes e Serviços* (UA, 2026/2027).

MPLS network with 16 nodes and 29 links supporting two unicast services:
- **Service 1** – each flow routed through a single path;
- **Service 2** – each flow routed through a pair of link-disjoint paths with 1:1 protection.

## Structure (`matlab/`)

Main scripts (run from the `matlab/` folder):

| File | Description |
|---|---|
| `task1.m` | Task 1 – most available path (S1) / pair of paths (S2); availability, capacity, upgrades, loads and energy |
| `task1_plots.m` | Figures of the Task 1 solution (saved in `figures/`) |
| `computeCandidates.m` | Candidate paths (k shortest paths / pairs) for k = 6, 12, 20, saved in `candidates_k*.mat` |
| `task2.m` | Task 2 – MSHC minimizing energy for 60 s with k = 6, 12, 20 |
| `task3.m` | Task 3 – same MSHC minimizing the investment cost for 60 s with k = 6, 12, 20 |
| `InputDataProject2.mat` | Input data (Nodes, Links, L, T1, T2) |
| `task*_output.txt`, `task*_solution.mat`, `task*_results.mat` | Results |

Functions provided by the professor (`utils_prof/`): `calcLinkBand1to1.m`, `kShortestPath.m`, `kShortestPathPairs.m`, `plotGraph.m`.

Auxiliary functions developed for the project (`utils/`). Both folders are added to the path by each script:

| File | Description |
|---|---|
| `evaluateSolution.m` | All performance parameters of a solution (availability, capacity, upgrades, investment, loads, energy) |
| `linkAvailability.m`, `pathAvailability.m` | Link availability model (Vasseur et al., MTTR = 12 h, CC = 220 km) and path availability |
| `buildCandidates.m`, `buildNet.m` | Candidate paths of all flows; network data + links of each candidate path |
| `MSHC.m` | Multi Start Hill Climbing (generic: receives the objective function) |
| `greedyRandomized.m`, `hillClimbing.m` | Greedy Randomized construction and best-neighbour Hill Climbing |
| `objEnergy.m`, `lbEnergy.m`, `isBetter.m` | Energy objective (penalty for infeasible solutions, lexicographic tie-break), energy lower bound to prune neighbours, lexicographic comparison |
| `objInvest.m` | Investment objective (penalty for infeasible solutions; tie-break by capacity above 100 Gbps) |
| `printResults.m`, `plotSolution.m`, `plotFlowPaths.m` | Output tables and figures |

## Running

```matlab
cd matlab
task1          % ~3 min (enumerates all path pairs of Service 2)
task1_plots    % figures from task1_solution.mat
computeCandidates   % once: candidate paths for k = 6, 12, 20 (~1 min)
task2          % 3 x 60 s
task3          % 3 x 60 s
```

## Report

`report/relatorio.tex` (Portuguese). Compile from `report/`: `pdflatex relatorio.tex` (twice). Code listings and figures are read from `../matlab/`.

## Status
- [x] Task 1
- [x] Task 2 – Multi Start Hill Climbing minimizing energy consumption
- [x] Task 3 – Multi Start Hill Climbing minimizing investment cost
- [x] Task 4 – Comparison (report, first version)
