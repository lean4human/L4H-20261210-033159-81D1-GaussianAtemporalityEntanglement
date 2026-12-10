# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Gaussian atemporality imply entanglement for two-mode Gaussian states?

## Original statement

    Prove or disprove that every spatially physical two-mode Gaussian covariance matrix in standard form that is Gaussian-atemporal is the covariance matrix of an entangled state.

## Source or original work

    Minjeong Song, Jayne Thompson, Matthew S. Winnel, Biveen Shajilal, Timothy C. Ralph, Syed M. Assad, and Mile Gu, “Gaussian Atemporality: When Gaussian Quantum Correlations Imply Common Cause,” arXiv:2508.11804v2 (7 October 2025). Section III.D, printed and PDF p. 6, right column below Fig. 3, “From Fig. 3, Gaussian-atemporality appears to imply entanglement.”

## Definitions and assumptions

    Use quadrature order $(q_A,p_A,q_B,p_B)$ and units $\hbar=2$. Let $V_A,V_B,C\in\mathbb R^{2\times2}$, and write
    $$
    V=\begin{pmatrix}V_A&C\\C^{\mathsf T}&V_B\end{pmatrix},
    \qquad
    \Omega=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
    $$
    Standard form means that $V_A$ and $V_B$ are diagonal. Spatial physicality means $V+i(\Omega\oplus\Omega)\succeq 0$, where $\succeq 0$ denotes Hermitian positive semidefiniteness. This condition ensures that both local blocks are invertible.
    
    Define the forward atemporality matrix by
    $$
    T=C^{\mathsf T}V_A^{-1},\qquad N=V_B-C^{\mathsf T}V_A^{-1}C,
    \qquad X(V_A,V_B,C)=N+i\Omega-iT\Omega T^{\mathsf T}.
    $$
    Gaussian atemporality means that both $X(V_A,V_B,C)$ and $X(V_B,V_A,C^{\mathsf T})$ fail to be positive semidefinite. For the two-mode Gaussian positive partial transpose (PPT) criterion, set $\Lambda=\operatorname{diag}(1,-1,1,1)$, which flips $p_A$. Entanglement is the failure of
    $$
    \Lambda V\Lambda+i(\Omega\oplus\Omega)\succeq 0.
    $$
