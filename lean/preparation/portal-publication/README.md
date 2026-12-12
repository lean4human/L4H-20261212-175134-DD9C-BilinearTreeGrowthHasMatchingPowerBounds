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

## Source attribution

Authors: Vuong Bui

Location: Question One on page four of Growth of bilinear maps II: Bounds and orders, arXiv version four. The definitions are in Section Two on pages four and five.

Vuong Bui posed Question One. Trureturing provided a Lean refutation using a two dimensional system with growth rate one and exact dyadic maxima.

Previous manuscript commit: `31d149a8452dd5cb84b665f50425103e2663787e`

## 中文题面

对每个整数 $n\ge1$，考虑具有 $n$ 个叶子的所有有序二叉树，其中每个内部顶点恰有两个子节点，叶子可以处于不同深度。将 $s$ 放在每个叶子上，每个内部顶点按从左到右的顺序对其两个子节点的值施加 $\star$。令 $A_n$ 为所得根向量的集合，并定义最大坐标值及其指数增长率

$$
g(n)=\max\{v_k : v\in A_n,\ 1\le k\le d\},\qquad
\lambda=\lim_{n\to\infty}g(n)^{1/n}.
$$

对每个这样的系统，是否都存在实指数 $r$ 和正实常数 $a,b$，三者均与 $n$ 无关，使得

$$
a n^r\lambda^n\le g(n)\le b n^r\lambda^n
\qquad(n\ge 1).
$$
