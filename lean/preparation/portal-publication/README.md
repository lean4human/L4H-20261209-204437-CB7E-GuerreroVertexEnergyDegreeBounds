# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Guerrero’s conjecture on vertex energy and degree bounds (Remark 6)

## Original statement

    Let $G=(V,E)$ be a finite simple connected graph with adjacency matrix $A$, diagonal degree matrix $D$ and normalized Laplacian $\mathcal{L}=I-D^{-1/2}AD^{-1/2}$. For a real symmetric matrix $M$, let $|M|=(MM^{\mathsf{T}})^{1/2}$ be its positive semidefinite absolute value. Define the adjacency energy of a vertex $v$ by $E_G(v)=|A|_{vv}$ and its normalized Laplacian energy by $\operatorname{LE}_G(v)=|\mathcal{L}-I|_{vv}$. Write $d_{\min}$ and $d_{\max}$ for the minimum and maximum vertex degrees of $G$.
    
    Does every such graph satisfy
    $$
    d_{\min}\operatorname{LE}_G(v)\le E_G(v)\le d_{\max}\operatorname{LE}_G(v)
    $$
    for every $v\in V$?

## Source or original work

    J. Guerrero, Laplacian Energies of Vertices, arXiv:2201.01252v1 (2022), §4.1, Remark 6 (Conjecture), p. 13.

## Definitions and assumptions

    At vertex $v$, the diagonal entry of $D^{-1/2}$ is $1/\sqrt{d_v}$ for $d_v>0$ and is set to zero when $d_v=0$.
