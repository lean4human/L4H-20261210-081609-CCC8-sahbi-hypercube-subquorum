# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sahbi’s Conjecture 6.4 on the Sub-Quorum Chromatic Number of Hypercubes

## Original statement

    For every integer $n\ge 2$, the sub-quorum chromatic number of the $n$-dimensional Boolean hypercube satisfies
    $$
    \psi_{\mathrm{sq}}(Q_n)=2^{n-1}.
    $$
    Here $\psi_{\mathrm{sq}}(Q_n)$ is the maximum number of colors attained by a sub-quorum coloring of $Q_n$, with the maximum taken over all colored supports.

## Source or original work

    Rafik Sahbi, Sub-quorum colorings of graphs, arXiv:2609.25128v1, 20 September 2026. DOI 10.48550/arXiv.2609.25128. §6.2, Conjecture 6.4, printed and PDF p. 10.

## Definitions and assumptions

    The vertices of $Q_n$ are $\{0,1\}^n$, and two vertices are adjacent exactly when they differ in one coordinate. For $k\ge 1$, a sub-quorum coloring uses a support $S\subseteq V(Q_n)$ and a surjection $f\colon S\to\{1,\ldots,k\}$. Write $N_{Q_n}[v]$ for the closed neighborhood of $v$. For every $v\in S$, require
    $$
    2\bigl|\{u\in N_{Q_n}[v]\cap S:f(u)=f(v)\}\bigr|
    \ge \bigl|N_{Q_n}[v]\cap S\bigr|.
    $$
    Both counts include $v$ once and count only colored vertices.
