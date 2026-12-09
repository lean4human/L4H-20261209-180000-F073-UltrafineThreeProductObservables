# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Three product observables on two qutrits that detect entanglement only as a triple

## Original statement

    Do there exist three product observables $M_i=A_i\otimes B_i$ on two qutrits, with $i\in\{1,2,3\}$, satisfying both of the following?
    
    1. For every distinct pair of indices $i,j$ and every density matrix $\rho$, there is a separable density matrix $\sigma$ with $\operatorname{Tr}(\sigma M_k)=\operatorname{Tr}(\rho M_k)$ for both $k=i$ and $k=j$. The same $\sigma$ matches both expectations and may depend on $(i,j)$ and $\rho$.
    2. There is a density matrix $\rho$ such that no separable density matrix $\sigma$ satisfies $\operatorname{Tr}(\sigma M_k)=\operatorname{Tr}(\rho M_k)$ for all $k\in\{1,2,3\}$.

## Source or original work

    Gachechiladze, Wyderka, and Gühne ask for such a triple in §4 (Summary), p. 12 of arXiv:1805.06404v2. The question leaves the local dimensions unspecified. An example on two qutrits answers the existence question.

## Definitions and assumptions

    The bipartite Hilbert space is $\mathbb{C}^3\otimes\mathbb{C}^3$. Each local factor $A_i$ and $B_i$ is a Hermitian $3\times3$ complex matrix. A density matrix is positive semidefinite and has trace one. A separable state is a convex combination of projectors onto unit product vectors $a\otimes b$, where $a,b\in\mathbb{C}^3$ have norm one.
