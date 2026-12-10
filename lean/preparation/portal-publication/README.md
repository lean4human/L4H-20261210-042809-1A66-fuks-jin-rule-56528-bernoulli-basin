# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fukś–Jin: the Bernoulli basin of the Rule 56528 local-structure recurrence

## Original statement

    Let $p\in[0,1]$, $q=1-p$, and let $(x_n,y_n,z_n)$ be the third-order local-structure orbit for the binary cellular automaton Rule 56528, with Bernoulli initial data
    $$
    (x_0,y_0,z_0)=(q^2,q^3,pq^2).
    $$
    Here the three coordinates approximate the block probabilities for $00$, $000$ and $010$ respectively, and the probability of $0$ is held fixed at $q$.
    
    Define the overlap quotient $B(u,v)$ to be $0$ when $v=0$ and $u/v$ otherwise. For a state $(x,y,z)$ put
    $$
    a=q-x,\quad b=x-1+2p,\quad w=q-x-z,\quad c=pq^4,
    $$
    and define the four overlap terms for blocks $0010$, $0100$, $00110$ and $001100$ by
    $$
    \begin{aligned}
    U&=B((x-y)z,a),\\
    V&=B(z(x-y),a),\\
    S&=B((x-y)w^2,ab),\\
    R&=B((x-y)^2w^2,a^2b).
    \end{aligned}
    $$
    The overlap update of Eqs. (17)–(18) sends $(x,y,z)$ to
    $$
    (x-c+U,\ y-c+U,\ 2c-V+z-U+S-R).
    $$
    This defines the orbit for every $p\in[0,1]$, including the singular endpoints.
    
    Show that for every $0<p<1$ and every $n\in\mathbb N$ both $q-x_n>0$ and $x_n-1+2p>0$. Thus each update of the interior orbit agrees with the rational recurrence of Eq. (19), namely
    $$
    \begin{aligned}
    x_{n+1}&=x_n-pq^4+\frac{(x_n-y_n)z_n}{q-x_n},\\
    y_{n+1}&=y_n-pq^4+\frac{(x_n-y_n)z_n}{q-x_n},\\
    z_{n+1}&=2pq^4-\frac{2(x_n-y_n)z_n}{q-x_n}+z_n\\
    &\quad+\frac{(x_n-y_n)(q-x_n-z_n)^2}{(q-x_n)(x_n-1+2p)}\\
    &\quad-\frac{(x_n-y_n)^2(q-x_n-z_n)^2}{(q-x_n)^2(x_n-1+2p)}.
    \end{aligned}
    $$
    Prove the convergence, for every $p\in[0,1]$,
    $$
    \lim_{n\to\infty}(x_n,y_n,z_n)=(q-pq^2,\ q-2pq^2,\ pq^4).
    $$
    The limit is Eq. (20) of the paper. At $p=0$ and $p=1$ use the overlap update with the zero-denominator rule.

## Source or original work

    Henryk Fukś and Yucen Jin, Approximating dynamics of a number-conserving cellular automaton by a finite-dimensional dynamical system, arXiv:2601.00479v1 (1 January 2026), DOI 10.1142/S0129183120501727. §5, PDF Proposition 4 (HTML Proposition 5.1), printed and PDF p. 14, Eqs. (19)–(20). The proof on p. 16 after Eq. (22) explicitly leaves Bernoulli basin membership to a numerical illustration (Fig. 4, p. 17).

## Definitions and assumptions

    The parameter $p$ is a real number in $[0,1]$, $q=1-p$, and the orbit is indexed by $n\in\mathbb N$ starting at $0$. Use the stated Bernoulli initial data and the overlap recurrence at every step, with the exact invariant block probability $c=pq^4$ from Eq. (8).
