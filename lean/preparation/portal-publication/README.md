# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do unweighted fourth moments determine four-edge forest counts in trees?

## Original statement

    In the inversion part of Outlook item 1, Shapiro asks whether the unweighted fourth moment, together with Laplacian and lower-degree data, determines every four-edge support-forest count.
    
    Let $T$ and $T'$ be finite simple trees on the same number $n\ge 4$ of vertices. Suppose all of the following hold.
    
    1. Their Laplacian characteristic polynomials over $\mathbb Z$ coincide.
    2. $N_F(T)=N_F(T')$ for every forest $F$ with no isolated vertices and at most three edges, including disconnected forests.
    3. $M_r^{(2)}(T)=M_r^{(2)}(T')$ for each $r\in\{2,3,4\}$.
    
    Must $N_F(T)=N_F(T')$ hold for every forest $F$ with no isolated vertices and exactly four edges?

## Source or original work

    Boris Shapiro, arXiv:2605.17501v2 (14 August 2026). Section 12, page 13, Outlook item 1, inversion question. Equation (6.2), Section 6.1 and Theorem 7 specify the moments, support counts and cubic data.

## Definitions and assumptions

    For a graph $G$ and a forest $F$ with no isolated vertices, $N_F(G)$ counts subsets $S\subseteq E(G)$ whose graph, with edge set $S$ and vertex set consisting of the endpoints of $S$, is isomorphic to $F$. Ambient edges outside $S$ are ignored.
    
    For an edge $e$, let $\tau_e$ be the transposition of its endpoints. Let $c_1(\sigma)$ and $c_2(\sigma)$ count fixed points and two-cycles of a permutation $\sigma$ of the full vertex set. The unweighted moment is
    $$
    M_r^{(2)}(G)=\sum_{(e_1,\ldots,e_r)\in E(G)^r}
    \left(\binom{c_1(\sigma)}{2}+c_2(\sigma)-c_1(\sigma)\right),
    \qquad \sigma=\tau_{e_1}\cdots\tau_{e_r}.
    $$
    The sum runs over ordered edge tuples with repetitions allowed.
