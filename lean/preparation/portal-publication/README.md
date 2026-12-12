# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum abelian Cayley host order for the cubic graphs built from subcubic trees

## Original statement

    Determine the minimum abelian Cayley host order $\eta(G_T)$ for every tree $T$ in Proposition 4.19. Give an explicit formula or an exact procedure that yields an integer $m(T)$ from $T$. For each admissible $T$, show that some finite abelian Cayley host of order $m(T)$ contains $G_T$ as an induced subgraph, and that every finite abelian Cayley host of $G_T$ has order at least $m(T)$.
    
    The resulting graph has $n=6p+10$ vertices. Theorem 4.21 gives the family-wide lower bound $\eta(G_T)\ge 3n/2$. The general Sidon-set construction in Section 2.1 gives the upper bound $\eta(G_T)\le q^2$ for any odd prime $q\ge n$. For the one-vertex tree, $H=G_{K_1}$ has $\eta(H)=36$ by Theorem 5.1, with the order-$36$ host supplied by Theorem 4.22.

## Source or original work

    Rigobert Fokam Souop and Laurent Bitjoka, Degree deficiency, rigidity and a spectral obstruction for induced embeddings into abelian Cayley graphs (arXiv:2611.38617v1, 2026). Section Eight, Problem One, the minimum host order clause in the second sentence. The construction immediately precedes Proposition Four dot Nineteen.

## Definitions and assumptions

    Let $T$ be a finite tree on $p\ge 1$ vertices with maximum degree $\Delta(T)\le 3$. Let $J$ be the graph obtained by subdividing one edge of $K_4$ once. At each vertex $x$ of $T$, attach exactly $3-d_T(x)$ fresh, pairwise disjoint copies of $J$. Join each copy to $x$ by one edge incident to its subdivision vertex. Retain all edges of $T$ and of the copies of $J$, and use precisely the specified attachment edges between these parts.
    
    An admissible host is $\operatorname{Cay}(\Gamma,S)$, where $\Gamma$ is a finite abelian group, $S\subseteq\Gamma\setminus\{0\}$ and $S=-S$. Its order is $|\Gamma|$. An induced embedding is an injection $\lambda\colon V(G_T)\to\Gamma$ such that for all distinct $u,v\in V(G_T)$, adjacency of $u,v$ is equivalent to $\lambda(u)-\lambda(v)\in S$.
