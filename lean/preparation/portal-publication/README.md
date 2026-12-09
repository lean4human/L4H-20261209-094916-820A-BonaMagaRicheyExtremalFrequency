# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bóna–Maga–Richey’s extremal question on the limiting frequency of ones when forbidding a binary word

## Original statement

    For each nonempty binary word $w$ and each integer $n\ge 1$, let $\Omega_n^w$ be the set of length-$n$ binary words that do not contain $w$ as a contiguous factor. Write $|v|_1$ for the number of ones in $v$ and set
    $$
    \rho_n^w=\frac{\sum_{v\in\Omega_n^w}|v|_1}{n|\Omega_n^w|}.
    $$
    Let $\rho^w$ denote the limit of $\rho_n^w$ as $n\to\infty$ when it exists.
    
    For every integer $k\ge 1$, let $u_k=10^{k-1}$ and let $\operatorname{rev}(u_k)$ be its reversal. Do the limits $\rho^w$ exist for every $w\in\{0,1\}^k$, with both inequalities
    $$
    \rho^w\le\rho^{u_k}\qquad\text{and}\qquad\rho^w\le\rho^{\operatorname{rev}(u_k)}.
    $$
    holding for every such $w$?

## Source or original work

    Miklós Bóna, Balázs Maga, and Jacob Richey, Letter frequency in shifts of finite type with one forbidden word, arXiv:2606.06655v2 (2026). §5.3, “Extremal ρ values,” opening sentence, printed and PDF p. 19. Definitions 2.1 and 2.4 are on pp. 3–4.

## Definitions and assumptions

    Both $k$ and $n$ are positive integers. The alphabet is $\{0,1\}$, and the comparison includes every binary word of length $k$, including constant words.
