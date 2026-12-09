# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barry–Kevrekidis Conjecture 4.4 on the Spectrum of Alternating Vortex Polygons

## Original statement

    For every even integer $N\ge 6$, let $J_N$ be the Cartesian Jacobian of the point-vortex vector field at the regular unit $N$-gon specified below. Prove that the real spectrum of $J_N$ is invariant under $\lambda\mapsto-\lambda$ and contains exactly $N/2-2$ distinct pairs $\{\lambda,-\lambda\}$ with $\lambda>0$. Count each pair of eigenvalue values once, regardless of algebraic multiplicity. Equivalently, the set of nonzero real roots of $\det(\lambda I_{2N}-J_N)$ has cardinality $N-4$ and is invariant under negation.

## Source or original work

    Anna M. Barry and P. G. Kevrekidis, Few-Particle Vortex Cluster Equilibria in Bose–Einstein Condensates: Existence and Stability, arXiv:1306.1545v2 (10 June 2013). J. Phys. A: Math. Theor. 46, 445001 (2013), DOI 10.1088/1751-8113/46/44/445001. §4.1, Conjecture 4.4, p. 12 (BEC_VFP6.tex, lines 630–631). See §2, Eqs. (1)–(2), p. 3, and §4.1, pp. 9–10, including Lemma 4.2, for the model and normalization.

## Definitions and assumptions

    Use the planar point-vortex ODE in Eqs. (1)–(2) with interaction parameter $b=2$, constant precession frequency $\Omega=1/2$, and charges $S_j=(-1)^{j+1}$ for $j=1,\dots,N$. Write $d_{jk}^2=(x_j-x_k)^2+(y_j-y_k)^2$. On configurations with pairwise distinct vertices, the equations are
    
    $$
    \begin{aligned}
    \dot x_j&=-\tfrac12 S_j y_j-\sum_{k\ne j} S_k\frac{y_j-y_k}{d_{jk}^2},\\
    \dot y_j&=\phantom{-}\tfrac12 S_j x_j+\sum_{k\ne j} S_k\frac{x_j-x_k}{d_{jk}^2}.
    \end{aligned}
    $$
    
    The equilibrium of Lemma 4.2 has vertices $(x_j,y_j)=(\cos(2\pi j/N),\sin(2\pi j/N))$. The Jacobian is the $2N\times 2N$ matrix of the first partial derivatives of this vector field in $(x_1,\dots,x_N,y_1,\dots,y_N)$ at that equilibrium.
