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

## Running

```matlab
cd matlab
task1          % ~3 min (enumerates all path pairs of Service 2)
task1_plots    % figures from task1_solution.mat
```

## Status
- [x] Task 1
- [ ] Task 2 – Multi Start Hill Climbing minimizing energy consumption
- [ ] Task 3 – Multi Start Hill Climbing minimizing investment cost
- [ ] Task 4 – Comparison
