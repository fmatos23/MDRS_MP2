# MDRS – Mini-Project 2: Traffic Engineering of Telecommunication Networks

MATLAB implementation of Mini-Project 2 of *Modelação e Desempenho de Redes e Serviços* (UA, 2026/2027).

MPLS network with 16 nodes and 29 links supporting two unicast services:
- **Service 1** – each flow routed through a single path;
- **Service 2** – each flow routed through a pair of link-disjoint paths with 1:1 protection.

## Structure (`matlab/`)

| File | Description |
|---|---|
| `task1.m` | Task 1 – most available path (S1) / pair of paths (S2); availability, capacity, upgrades, loads and energy |
| `task1_plots.m` | Figures of the Task 1 solution (saved in `figures/`) |
| `evaluateSolution.m` | Computes all performance parameters of a solution (reused in Tasks 2 and 3) |
| `linkAvailability.m`, `pathAvailability.m` | Link availability model (Vasseur et al., MTTR = 12 h, CC = 220 km) and path availability |
| `printResults.m`, `plotSolution.m`, `plotFlowPaths.m` | Output tables and figures |
| `calcLinkBand1to1.m`, `kShortestPath.m`, `kShortestPathPairs.m`, `plotGraph.m` | Functions provided by the course |
| `InputDataProject2.mat` | Input data (Nodes, Links, L, T1, T2) |
| `task1_output.txt`, `task1_solution.mat` | Results of Task 1 |
| `computeCandidates.m`, `buildCandidates.m` | Candidate paths (k shortest paths / pairs) for k = 6, 12, 20, saved in `candidates_k*.mat` |
| `task2.m` | Task 2 – runs the MSHC minimizing energy for 60 s with k = 6, 12, 20 |
| `MSHC.m` | Multi Start Hill Climbing (generic: receives the objective function) |
| `greedyRandomized.m`, `hillClimbing.m` | Greedy Randomized construction and best-neighbour Hill Climbing |
| `objEnergy.m`, `lbEnergy.m`, `isBetter.m` | Energy objective (with penalty for infeasible solutions and lexicographic tie-break), energy lower bound used to prune neighbours, lexicographic comparison |
| `buildNet.m` | Packs network data and pre-computes the links of each candidate path |
| `task2_output.txt`, `task2_results.mat` | Results of Task 2 |
| `task3.m` | Task 3 – runs the same MSHC minimizing the investment cost for 60 s with k = 6, 12, 20 |
| `objInvest.m` | Investment objective (penalty for infeasible solutions; tie-break by capacity above 100 Gbps) |
| `task3_output.txt`, `task3_results.mat` | Results of Task 3 |

## Running

```matlab
cd matlab
task1          % ~3 min (enumerates all path pairs of Service 2)
task1_plots    % figures from task1_solution.mat
computeCandidates   % once: candidate paths for k = 6, 12, 20 (~1 min)
task2          % 3 x 60 s
task3          % 3 x 60 s
```

## Status
- [x] Task 1
- [x] Task 2 – Multi Start Hill Climbing minimizing energy consumption (analysis 2.d to be written)
- [x] Task 3 – Multi Start Hill Climbing minimizing investment cost (run in MATLAB and analysis 3.d to be written)
- [ ] Task 4 – Comparison
