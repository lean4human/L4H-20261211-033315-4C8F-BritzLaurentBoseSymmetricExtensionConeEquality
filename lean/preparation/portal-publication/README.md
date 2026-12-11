# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Britz and Laurent’s extension cone equality question for Bose-symmetric marginals

## Original statement

    For every local dimension $n\ge 1$ and every hierarchy level $t\ge 2$, does the Bose-symmetric Doherty–Parrilo–Spedalieri cone coincide with the ordinary cone restricted to Bose-symmetric bipartite operators?
    $$
    \widetilde{\mathrm{DPS}}_n^{(t)}=\mathrm{DPS}_n^{(t)}\cap\mathrm{BS}(\mathbb C^n\otimes\mathbb C^n).
    $$
    Britz and Laurent ask whether equality holds beyond level one. In their discussion after equation 32, they propose strict inclusion for dimensions $n\ge 5$ at levels $t\ge 2$.

## Source or original work

    Jonas Britz and Monique Laurent, Semidefinite hierarchies for diagonal unitary invariant bipartite quantum states, arXiv:2512.06551v2. The equality question appears in Section 6 on page 44 and the strict inclusion formulation appears immediately after equation 32 on page 12.

## Definitions and assumptions

    Let $\Pi_k$ be the orthogonal projector onto the subspace of $(\mathbb C^n)^{\otimes k}$ fixed by every register permutation. A Bose-symmetric two-register operator is a Hermitian matrix $\rho$ with $\Pi_2\rho\Pi_2=\rho$. The space of these operators is denoted by $\mathrm{BS}(\mathbb C^n\otimes\mathbb C^n)$. Operators and partial traces are unnormalized.
    
    A certificate acts on one register $A$ and $t$ registers $B_1,\ldots,B_t$ and has marginal $\operatorname{Tr}_{B_2,\ldots,B_t}E=\rho$. Membership in $\mathrm{DPS}_n^{(t)}$ requires such an $E$ with $(I\otimes\Pi_t)E(I\otimes\Pi_t)=E$ and $E^{T_{B_1,\ldots,B_s}}\succeq 0$ for every $s=0,\ldots,t$. Membership in $\widetilde{\mathrm{DPS}}_n^{(t)}$ requires such an $E$ with $\Pi_{t+1}E\Pi_{t+1}=E$ and $E^{T_{B_1,\ldots,B_s}}\succeq 0$ for every $s=0,\ldots,\lfloor(t+1)/2\rfloor$. Here $T$ with an indexed set of registers denotes partial transpose in the standard tensor-product basis, and $s=0$ requires $E\succeq 0$.
