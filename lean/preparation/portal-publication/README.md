# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finch’s Conjecture 23 on the capture point and preperiod of recurrence (A)

## Original statement

    For each integer $k\ge 2$, let $(x_n)_{n\ge 1}$ be the sequence in $\mathbb{Z}/3\mathbb{Z}$ given by
    $$
    x_1=\cdots=x_{k-1}=0,\qquad x_k=1,\qquad
    x_n=x_{n-1}+x_{n-k}^2\quad(n\ge k+1).
    $$
    Let $N_A(k)$ be its least positive eventual period, the least integer $p\ge 1$ for which there is an integer $m\ge 0$ with $x_{n+p}=x_n$ for all $n>m$.
    
    Suppose $k\equiv 2$ or $3\pmod 4$ and $N_A(k)=4$. Put $G=\lceil (k-1)/4\rceil$. A run with $G$ gaps starts at an integer $r\ge k+1$ and has zeros exactly at $r,r+4,\ldots,r+4G$ within the interval $[r,r+4G]$. Let $z(k)$ be the least endpoint $r+4G$ of such a run, and let $\mu_A(k)$ be the least integer $\mu\ge 0$ with $x_{n+4}=x_n$ for every $n>\mu$.
    
    The conjecture asserts that for every such $k$,
    $$
    z(k)-\mu_A(k)=6.
    $$

## Source or original work

    Steven Finch, Three Quadratic Recurrences Modulo 3: What We Can Prove and What We Can Guess, arXiv:2610.34300v1 (2026). §7, Conjecture 23 and Definitions 21–22, printed and PDF p. 9. Definition 15 begins on p. 6. The capture criterion is Proposition 13 on p. 5. The numerical evidence on p. 10 starts with k = 3.

## Definitions and assumptions

    The indices of the recurrence are positive integers. The hypothesis $N_A(k)=4$ refers to the least positive eventual period. The specified run may be part of a longer run. The preperiod may be $0$, and $z(k)-\mu_A(k)$ is computed in the integers.
