library(igraph)
library(igraphdata)
library(Matrix)

setwd("C:/Users/lucac/iCloudDrive/Università/Corsi/II Anno/II Semestre/Network Analytics/ESAME")

#Carico il grafo dai file dei nodi e degli archi (esportati da Gephi)
Nodi <- read.csv("Nodi.csv", header = T, as.is = T)
Archi <- read.csv("Archi.csv", header = T, as.is = T)

# Creazione della rete
G<- graph_from_data_frame(d = Archi, directed = F, vertices = Nodi)

# Rappresentazione grafica della rete tramite un grafo
plot(G, vertex.color = "blue", vertex.size = 6, vertex.frame.color = "gray", vertex.label.color = "black", vertex.label.cex = 0.6, vertex.label.dist = 1, edge.width = 0.5) 

#Cardinalità dei nodi e degli archi
vcount(G) #Nodi
ecount(G) #Archi

#Comando booleano che indica se il grafo è connesso
is.connected(G)

# Coefficiente di clustering medio
transitivity(G)

# Lunghezza media del cammino
average.path.length(G)

# Densità della rete
edge_density(G)

# Creo un istogramma del grado dei nodi
hist(degree(G), main="Istogramma dei gradi")

# Creo un log log plot del grado dei nodi
d.nodi <- degree(G) #calcolo del grado dei nodi della rete
dd.nodi <- degree.distribution(G) #calcolo della distribuzione dei gradi
d <- 1:max(d.nodi)-1 #creazione dei punti per il log log plot
ind <- (dd.nodi != 0)
plot(d[ind], dd.nodi[ind], log="xy", col="blue", xlab=c("Log-Degree"), ylab=c("Log-Intensity"),main="Log-Log distribuzione dei gradi")

#Dimensione della clique massimale
clique_num(G)

#Nodi della clique massimale
largest_cliques(G)

# verifico se è un triangolato
is_chordal(G)

#Correlazione tra il grado dei nodi ed il coefficiente di clustering
cor(Nodi$degree, Nodi$clustering)

#Plot della correlazione tra grado e coefficiente di clustering
plot(Nodi$degree, Nodi$clustering)

#Correlazione tra il grado dei nodi ed il numero dei triangoli nella rete
cor(Nodi$degree, Nodi$triangles)

#Plot della correlazione tra grado e numero di triangoli nella rete
plot(Nodi$degree, Nodi$triangles)

#Centralità betweenness del grafo
estimate_betweenness(
  G,
  vids = V(G),
  directed = FALSE,
  cutoff=-1,
  weights = NULL,
)

#Centralità del grafo
centr_degree(
  G,
  mode = c("all", "out", "in", "total"),
  loops = TRUE,
  normalized = TRUE
)

#Centralità closenness
centr_clo(G,
          mode = c("out", "in", "all", "total"),
          normalized = TRUE)

#Algoritmo divisivo betweenes suglia rchi
edge.betweenness.community(G)

#Propagazione
walktrap.community(G) #random walk


#Modularità con il greedy method (hiearchical, fast method)
c1 = cluster_fast_greedy(G) #misura di modularità
modularity(c1)

B = modularity_matrix(G) #matrice di modularità

membership(c1)

#comunità
cluster_louvain(G)
length((cluster_louvain(G))) #numero delle comunità presenti
plot(G, vertex.color = c1$membership)

#Robustezza
robustness(G, type = c("vertex", "edge"), measure = c("degree", "random"), N = 100) #non funziona per versione del pacchetto "igraph"
