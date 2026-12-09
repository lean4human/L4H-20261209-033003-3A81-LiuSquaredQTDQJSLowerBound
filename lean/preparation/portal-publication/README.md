# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liu’s conjectured squared lower bound for quantum Jensen–Shannon divergence

## Original statement

    Let $\rho$ and $\sigma$ be density matrices on the same finite-dimensional complex Hilbert space. Write $\Delta=\rho-\sigma$ and $A=\rho+\sigma$. The unmeasured quantum triangular discrimination is
    $$
    \operatorname{QTD}(\rho,\sigma)=\tfrac12\operatorname{Tr}(\Delta A^{-1/2}\Delta A^{-1/2}).
    $$
    For the von Neumann entropy in bits, $S_2(\tau)=-\operatorname{Tr}(\tau\log_2\tau)$, define
    $$
    \operatorname{QJS}_2(\rho,\sigma)=S_2\!\left(\tfrac{\rho+\sigma}{2}\right)-\tfrac{S_2(\rho)+S_2(\sigma)}{2}.
    $$
    Does $\operatorname{QTD}(\rho,\sigma)^2\le \operatorname{QJS}_2(\rho,\sigma)$ hold for every such pair in every finite dimension?

## Source or original work

    Yupan Liu, Quantum state testing beyond the polarizing regime and quantum triangular discrimination, arXiv:2303.01952v5 (31 August 2025), §1.3, “Improved inequalities on the quantum triangular discrimination”, and §4.1, footnote 27. Published in Computational Complexity 34 (2025), article 11.

## Definitions and assumptions

    The dimension is finite and positive. Each state is positive semidefinite and has trace one. In $A^{-1/2}$, invert the square root on the support of $A$ and use zero on its kernel. Zero eigenvalues contribute zero to $S_2$, by the convention $0\log_2 0=0$.
