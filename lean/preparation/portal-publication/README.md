# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hellmuth–Thekkumpadan Puthiyaveedu Problem 3 on nonempty convex subgraphs of k-median graphs

## Original statement

    Is every nonempty geodesically convex subgraph $H$ of a $k$-median graph $G$, with $k\ge 1$, a $1$-median graph? In other words, must $H$ contain a medico vertex for distances measured using the edges of $H$?
    
    Problem 3 asks “Is every convex subgraph of a k-median graph G a 1-median graph?” Under the shortest-path definition taken literally, the empty subgraph is vacuously convex and has no medico vertex. The statement above makes the nonemptiness used in the proof of Proposition 5.19 explicit.

## Source or original work

    Marc Hellmuth and Sandhya Thekkumpadan Puthiyaveedu, On a generalization of median graphs: k-median graphs, arXiv:2304.06453v1 (13 April 2023). Section 5.1, Problem 3, p. 12.

## Definitions and assumptions

    For a connected simple undirected graph $G$, let $I_G(x,y)$ be the set of vertices lying on a shortest path between vertices $x,y$. A vertex $a$ is medico if $I_G(a,x)\cap I_G(a,y)\cap I_G(x,y)$ is a singleton whenever $a,x,y$ are pairwise distinct. A $k$-median graph has at least $k$ distinct medico vertices. In particular, $1$-median means having at least one medico vertex. A subgraph is geodesically convex if it contains every shortest ambient path between any two of its vertices, including all edges of each path. The paper works with finite graphs. The Lean target quantifies over arbitrary vertex types, states ambient connectivity explicitly as supplied by Observation 3.2 for $k$-median graphs, and uses one ambient medico, the case $k=1$. Its conclusion gives connectivity and a medico of $H$.
