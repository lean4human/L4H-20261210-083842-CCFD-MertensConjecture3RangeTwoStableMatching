# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mertens’s Conjecture 3 for stable matchings on range-two cycles

## Original statement

    For each integer $N\ge 5$, take the labelled vertices $\mathbb Z/N\mathbb Z$ with an edge between two vertices exactly when their difference is $\pm1$ or $\pm2$ modulo $N$. Each vertex independently chooses a uniformly random strict ranking of its four neighbors. A matching uses only edges and may leave vertices unmatched. An edge outside the matching is a blocking pair if each endpoint is unmatched or strictly prefers the other endpoint to its assigned partner. A matching is stable if it has no blocking pair.
    
    Let $p_N$ be the probability that the profile admits a stable matching. Equivalently, $p_N$ is the number of successful profiles divided by $24^N$, with each successful profile counted once. Prove that there are real constants $q,c,C$ with $0<q<1$ and $c,C>0$ such that, for every integer $N\ge 7$,
    $$
    c q^N \le p_N \le C q^N.
    $$

## Source or original work

    Stephan Mertens, “Random Stable Matchings,” J. Stat. Mech. (2005) P10008, doi:10.1088/1742-5468/2005/10/P10008. arXiv:cond-mat/0509221v2, §3.2, p. 7, Conjecture 3, equation (15), specialized to dimension one and range two.

## Definitions and assumptions

    The lattice has periodic boundary conditions and is labelled. The same $q,c,C$ apply to both odd and even $N$. The Lean parameter is $n=N-5$, so $n\ge 2$ means $N\ge 7$.
