# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna's OEIS A381365 conjecture on scaled bilateral product coefficients modulo nine

## Original statement

    Prove that the normalized integer formal power series $A(x)=\sum_{n\ge0}a(n)x^n$ with $a(0)=1$ satisfying the bilateral generating equation
    $$\frac13=\sum_{j\in\mathbb Z}x^j A(x)^j\bigl(A(x)^j+2x\bigr)^{2j-1}\bigl(x^j+2A(x)\bigr)^{2j-1}.$$
    exists, and that for every such series and every integer index $n>0$,
    $$a(n)\equiv6\pmod9.$$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences (OEIS), A381365 (21 February 2025). A381365, COMMENTS ("Conjecture: for n > 0, a(n) == 6 (mod 9)."), NAME and FORMULA (1); OFFSET, EXAMPLE and AUTHOR.

## Definitions and assumptions

    Work in $\mathbb{Z}[[x]]$ for $A(x)$ and evaluate the summand $T_j(x)=x^jA(x)^j(A(x)^j+2x)^{2j-1}(x^j+2A(x))^{2j-1}$ in $\mathbb{Q}((x))$, allowing integer exponents. Interpret the bilateral sum coefficientwise. For all natural numbers $N,K$ with $K\ge N$, require
    $$\sum_{j=-K}^{K}[x^N]T_j(x)=\begin{cases}1/3&N=0,\\0&N>0.\end{cases}$$
    The positive-index summand has order at least $j$ for $j>0$, and the summand indexed by $-k$ has order at least $2k^2$ for $k>0$. The zero-index term is $((1+2x)(1+2A(x)))^{-1}$. This gives the finite coefficient windows for the normalized series. The OEIS entry begins $1,6,267,13686,850848,\ldots$.
