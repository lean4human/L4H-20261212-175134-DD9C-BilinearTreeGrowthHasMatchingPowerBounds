# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bui’s Question One on a common exponent for bilinear growth bounds

## Original statement

    For each integer $n\ge1$, let $A_n$ be the set of root values obtained from all full ordered binary trees with $n$ leaves, placing $s$ at each leaf and applying $\star$ to the left and right child values at each internal vertex. Define the maximum coordinate and its exponential growth rate by
    
    $$
    g(n)=\max\{v_k : v\in A_n,\ 1\le k\le d\},\qquad
    \lambda=\lim_{n\to\infty}g(n)^{1/n}.
    $$
    
    Must every such system admit a real exponent $r$ and positive constants $a,b$, independent of $n$, such that
    
    $$
    a n^r\lambda^n\le g(n)\le b n^r\lambda^n
    \qquad\text{for all }n\ge 1.
    $$

## Source or original work

    Vuong Bui, Growth of bilinear maps II: Bounds and orders, arXiv version four, May 2024. Question One on page four.

## Definitions and assumptions

    Let $d\ge1$ be an integer and let $s\in\mathbb{R}^d$ have strictly positive coordinates. Let $\star$ be the bilinear product on $\mathbb{R}^d$ with real coefficients $c^{(k)}_{ij}\ge 0$, given by
    
    $$
    (x\star y)_k=\sum_{i=1}^d\sum_{j=1}^d c^{(k)}_{ij}x_i y_j.
    $$
