# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Iosue–Mooney–Ehrenberg–Gorshkov Conjecture 4.9 on subgroups of projective toric 2-designs

## Original statement

    Let $d\ge 1$ be an integer and put $T=\mathbb{R}/(2\pi\mathbb{Z})$. The projective torus $P(T^d)$ is the quotient of $T^d$ by its diagonal circle. Let $X\subset P(T^d)$ be a finite projective toric $2$-design of size $d^2$. Represent each point by its phase vector with first coordinate zero. Suppose that for all distinct $\phi,\theta\in X$,
    
    $$\left|\sum_{j=1}^d e^{i(\phi_j-\theta_j)}\right|^2\in\{0,d\}.$$
    
    Must $X$ be an additive subgroup of $P(T^d)$?

## Source or original work

    Joseph T. Iosue, T. C. Mooney, Adam Ehrenberg and Alexey V. Gorshkov, Projective toric designs, quantum state designs, and mutually unbiased bases, Quantum 8, 1546 (2024), DOI 10.22331/q-2024-12-03-1546, arXiv:2311.13479v3. §4.3, Conjecture 4.9, printed and PDF p. 15. The overlap condition is Eq. (25) in §4.2, p. 13.

## Definitions and assumptions

    The design has nonnegative point weights $\lambda_\phi$ of total mass $1$. For every $a_1,a_2,b_1,b_2\in\{1,\dots,d\}$, with repetitions allowed, its second moment is
    
    $$\sum_{\phi\in X}\lambda_\phi e^{i(\phi_{a_1}+\phi_{a_2}-\phi_{b_1}-\phi_{b_2})}=\begin{cases}1 & \text{if the two index multisets agree},\\0 & \text{otherwise}.\end{cases}$$
    
    The multisets are formed from $(a_1,a_2)$ and $(b_1,b_2)$. Lean uses the scaled weights $w_\phi=|X|\lambda_\phi$, so the moment values are $|X|$ and $0$. The uniformly weighted case has $w_\phi=1$ for each point. In the first-coordinate-zero representatives the group law is coordinatewise addition.
