# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s least length threshold for factor dominance in consecutive products

## Original statement

    For positive integers $x$ and $k$, write
    $$
    P(x,k)=\prod_{i=1}^{k}(x+i)=u_k(x)v_k(x),\qquad \gcd(u_k(x),v_k(x))=1,
    $$
    where $v_k(x)$ is the product of primes with exponent exactly one in $P(x,k)$, and $u_k(x)$ is the product of the full prime powers with exponent at least two.
    
    Erdős asked for an estimate of the least nonnegative integer $k_0(x)$ such that $u_k(x)>v_k(x)$ for every $k>k_0(x)$, with $x$ fixed. Find this threshold by proving that it equals the following finite maximum for every positive integer $x$.
    $$
    B(x)=\max\{x,512-x\}-1,\qquad
    k_0(x)=\max\bigl(\{0\}\cup\{k:1\le k\le B(x),\ u_k(x)\le v_k(x)\}\bigr).
    $$
    In particular, prove that $0\le k_0(x)\le B(x)$.

## Source or original work

    Paul Erdős, Problems and results on consecutive integers and prime factors of binomial coefficients, Rocky Mountain Journal of Mathematics, volume 15, number 2, Spring 1985, pages 353–363. Printed page 361, the question immediately after equation twenty-one.

## Definitions and assumptions

    The starting value $x$ and the length $k$ are positive integers. Thresholds are nonnegative integers.
