# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum graph order for realizing every independent set weak order

## Original statement

    For every integer $m \ge 1$, determine the smallest integer $M(m)$ such that every weak order on $[m]$ is exactly the weak order induced by the independent set sequence of some finite simple graph $G$ with $\alpha(G)=m$ and $\lvert V(G)\rvert\le M(m)$. The witnessing graph may depend on the weak order.
    
    Give the exact value as a function of $m$ and prove it is sharp. For each $m$, give a uniform upper bound of that value over all weak orders and show that some weak order on $[m]$ forces at least that many vertices in every realizing graph.

## Source or original work

    Taylor Ball, David Galvin, Catherine Hyry and Kyle Weingartner. Independent set and matching permutations. Journal of Graph Theory, volume 99, issue 1, pages 40–57, 2022. Author manuscript, page sixteen, Problem Four dot Two.

## Definitions and assumptions

    Write $[m]=\{1,\ldots,m\}$, and let $i_k(G)$ count the independent vertex sets of size $k$. The independence number $\alpha(G)$ is the largest size of an independent vertex set. A weak order is an ordered partition $(B_1,\ldots,B_b)$ of $[m]$ into nonempty blocks. If $r(k)=s$ for $k\in B_s$, exact realization means that
    $$
    i_j(G)\le i_k(G)\quad\Longleftrightarrow\quad r(j)\le r(k)
    \qquad\text{for every }j,k\in[m].
    $$
    Thus counts are equal within each block and strictly increase across successive blocks.
