# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Upper limit of the normalized maximum prime-power sum (1982 Schweitzer competition)

## Original statement

    For every positive integer $n$, let $f(n)$ be the sum of the largest power at most $n$ of each distinct prime divisor. Write $\mathbb{P}$ for the set of primes.
    
    $$
    f(n)=\sum_{\substack{p\in\mathbb{P}\\p\mid n}}p^{\lfloor\log_p n\rfloor}.
    $$
    
    For a natural cutoff $x\ge 3$, set
    
    $$
    m(x)=\max_{1\le n<x}f(n),\qquad
    A(x)=\frac{x\log x}{\log\log x},\qquad
    R(x)=\frac{m(x)}{A(x)}.
    $$
    
    For every $\varepsilon>0$, prove both bounds.
    
    - There exists a natural number $N\ge 3$ such that every natural number $x\ge N$ satisfies $R(x)<1+\varepsilon$.
    - For every natural number $N$, there exists a natural number $x\ge 3$ with $x\ge N$ and $1-\varepsilon<R(x)$.
    
    Equivalently, the upper limit is
    
    $$
    \limsup_{\substack{x\to\infty\\x\in\mathbb{N}}}R(x)=1.
    $$
    
    The same upper limit holds over real cutoffs. For real $x\ge 3$, the strict maximum satisfies $m(x)=m(\lceil x\rceil)$, and $A(\lceil x\rceil)/A(x)\to 1$ as $x\to\infty$.

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 114 (PDF p. 2), equation (4) and the sentence “(4) was posed by me at the "Schweitzer competition" in 1982.” The definition of the prime-power sum is on printed p. 113 (PDF p. 1). Theorem 4 and its proof are on printed pp. 116–117 (PDF pp. 4–5). The printed heading gives 1983. The author archive gives the bibliographic year 1984.

## Definitions and assumptions

    An empty sum is zero, so $f(1)=0$. The logarithm $\log$ is natural. The normalization is in $\mathbb{R}$ and its denominator is positive for $x\ge 3$.
