# Prison Network Analysis
Social network analysis of friendships among inmates in a 1950s male prison, using the "Prison" dataset (MacRae, 1960).

Final project for the **Network Analytics** course (Prof. Paolo Dell'Olmo), BSc in Statistics for Management, Sapienza University of Rome.

![Prison network](images/network_gephi.png)
*Layout: Yifan Hu Proportional (Gephi). Node size and colour are proportional to degree.*

---

## 1. Project Overview
The goal is to move beyond simple metrics and identify key influencers, communities, and the overall topology of the inmate network.

**Tools Used:**
* **Gephi:** for exploratory visualization and descriptive metrics.
* **R (igraph):** for statistical analysis, centrality and community detection.

---

## 2. Data
The dataset comes from the UCINET IV datasets: a 67×67 adjacency matrix of friendship ties between inmates (MacRae, 1960). The matrix, originally directed, was treated as an undirected network in Gephi.

* **Nodes:** 67 inmates
* **Edges:** 142 friendship ties

---

## 3. Key Questions and Methodology
1. What is the overall structure of the network? Is it dense, connected, and clustered?
2. Who are the most influential or central inmates?
3. Are there distinct social groups or "factions" within the prison?

The analysis covers global metrics, degree distribution, maximal cliques, centrality measures and community detection (edge betweenness, walktrap, fast greedy and Louvain).

---

## 4. Key Findings

### Global Network Metrics
The network is a single connected component, meaning no individual is completely isolated.

| Metric | Value |
|---|---|
| Nodes / Edges | 67 / 142 |
| Average degree | 4.239 |
| Density | 0.064 |
| Diameter | 7 |
| Average path length | 3.35 |
| Average clustering coefficient | 0.330 |
| Maximal clique | 5 nodes |

The network is sparse (density 0.064), but its clustering coefficient is much higher than the density, which shows a strong tendency to form tight-knit groups. Together with the short average path length, this points to a "small-world" structure.

![Degree distribution](images/degree_histogram.png)

### Centrality & Influence
The analysis revealed a decentralized structure (degree centralization: 0.1024): there isn't a single dominant "leader".

* **Top 3 "Brokers" (highest betweenness):** inmates **15, 7 and 29** are the main connectors between different social groups.
* **Degree vs. Triangles:** a strong positive correlation of **0.74** shows that inmates with more friends are part of many closed, triangular relationships, while the correlation between degree and clustering coefficient is close to zero (0.05).

![Degree vs Triangles Correlation](images/degree_vs_triangles.png)

### Community Structure
Modularity maximization with the fast greedy algorithm reaches a modularity of **0.556**, and the Louvain algorithm divides the network into **7 communities**, confirming a significant, non-random social structure.

![Network Communities](images/communities.png)

---

## 5. Conclusion
The prison network is not random: it is a "small-world" structure built on selective friendships and dense local communities. Influence is not concentrated in one leader, but distributed among well-connected inmates within groups and a few brokers who connect them.

---

## 6. Repository Structure
```
├── data/      original adjacency matrix, GraphML file, node and edge lists
├── code/      R script
├── gephi/     Gephi project
├── images/    figures used in this README
└── report/    full project report (in Italian)
```

## 7. How to Reproduce
1. Clone the repository.
2. Open `code/Progetto_R.R` and change the `setwd()` path at line 5 to the `data/` folder of your copy.
3. Install the required packages (`igraph`, `igraphdata`, `Matrix`) and run the script.

*Note: the script was written with an earlier version of igraph; some functions may show deprecation warnings in igraph 2.x.*

## Source
MacRae, J. (1960). Direct factor analysis of sociometric data. *Sociometry*, 23, 360–371. Data from the UCINET IV datasets.