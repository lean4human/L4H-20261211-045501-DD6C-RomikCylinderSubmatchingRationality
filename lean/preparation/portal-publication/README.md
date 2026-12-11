# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Romik’s cylinder submatching rationality conjecture

## Original statement

    For every noncrossing link pattern $\Pi'$ of order $k$, is there an even polynomial $Q_{\Pi'}\in\mathbb{Q}[X]$ of degree exactly $k(k+1)$, with every coefficient in $\mathbb{Z}[1/2]$, such that for every cylinder size $N\ge k$,
    $$
    \mathbb{P}_{\mathcal{C}_N}\bigl(\Pi'\text{ is a submatching of }\Pi_\omega\bigr)
    =\frac{Q_{\Pi'}(N)}{\displaystyle\prod_{j=1}^{k}(4N^2-j^2)^{k+1-j}}\,?
    $$
    The same polynomial must work at every such size, including $N=k$ for every positive order $k$.

## Source or original work

    Dan Romik’s conjecture appears as Conjecture One dot Twelve in his 2014 journal article. Melda Akyazi-Zavadski, Nathanaël Berestycki, and Sunil Chhita restate it in On Romik’s rationality conjectures for critical percolation, first arXiv version, in Conjecture Two dot Four and Equation Two dot One on printed page nine.

## Definitions and assumptions

    For a positive integer $N$, the semi-infinite cylinder $\mathcal{C}_N$ has circumference $2N$ and lattice vertex set $(\mathbb{Z}/(2N\mathbb{Z}))\times\mathbb{Z}_{\ge 0}$. In the completely packed $O(1)$ loop model, each square independently receives one of the two noncrossing pairings of adjacent side midpoints, with probability $1/2$ each. Join the pairings at each shared side midpoint, including across the periodic seam. The resulting paths pair the bottom boundary midpoints almost surely. Label those midpoints $1,\ldots,2N$ in cyclic order from a fixed origin, and write $\pi_\omega$ for the partner map of the random matching $\Pi_\omega$.
    
    A link pattern $\Pi'$ of order $k$ is a perfect matching of $\{1,\ldots,2k\}$ represented by a fixed-point-free involution $\pi'$. It is noncrossing if there are no $a<b<c<d$ with $\pi'(a)=c$ and $\pi'(b)=d$. It is a submatching of $\Pi_\omega$ if $\pi_\omega(i)=\pi'(i)$ for every $1\le i\le 2k$. The ring $\mathbb{Z}[1/2]$ consists of the rationals of the form $a/2^e$ with $a\in\mathbb{Z}$ and $e\in\mathbb{Z}_{\ge 0}$. An even polynomial has only even powers of the variable. With the empty pattern at order zero, the constant polynomial $1$ gives the formula at every positive cylinder size.

## Source attribution

Authors: Dan Romik

Location: Romik’s Conjecture One dot Twelve, restated in Conjecture Two dot Four and Equation Two dot One on printed page nine of the first arXiv version of On Romik’s rationality conjectures for critical percolation.

Dan Romik is the proposer. The conjecture appears in his 2014 journal article. Melda Akyazi-Zavadski, Nathanaël Berestycki, and Sunil Chhita restated it and proved rational function dependence for nested arches on cylinders of strictly larger order. Remark One dot Five in the same arXiv version reports that Romik obtained a full solution with AI assistance, to be reported in forthcoming work. The full proof text has not been independently verified.

Previous manuscript commit: `8787a4ec7063e39335d2eecb74dd75e563a58ee9`

## 中文题面

给定任意一个阶数为 $k$ 的非交叉连结型 $\Pi'$，是否存在偶多项式 $Q_{\Pi'}\in\mathbb{Q}[X]$，其次数恰为 $k(k+1)$，且所有系数都属于 $\mathbb{Z}[1/2]$，使得对每个满足 $N\ge k$ 的圆柱尺寸都有
$$
\mathbb{P}_{\mathcal{C}_N}\bigl(\Pi'\text{ 是 }\Pi_\omega\text{ 的子匹配}\bigr)
=\frac{Q_{\Pi'}(N)}{\displaystyle\prod_{j=1}^{k}(4N^2-j^2)^{k+1-j}}\,?
$$
同一个多项式须适用于所有这些尺寸，正阶数时也包括 $N=k$。
