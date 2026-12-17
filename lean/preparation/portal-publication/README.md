# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Parrilo, Robertson and Saracino’s conjecture on the minimum density of monochromatic three-term arithmetic progressions

## Original statement

    Let $V(n)$ be the minimum, over all two-colourings of $\{1,\ldots,n\}$, of the number of monochromatic three-term arithmetic progressions. Parrilo, Robertson and Saracino conjectured that the upper bound from their twelve-block colouring is asymptotically sharp. Is it true that
    
    $$\liminf_{n\to\infty}\frac{V(n)}{n^2}=\frac{117}{2192}\,?$$
    
    Their upper bound gives $\limsup_{n\to\infty}V(n)/n^2\leq 117/2192$. Thus the stated equality is equivalent to $V(n)=\bigl(\frac{117}{2192}+o(1)\bigr)n^2$ as $n\to\infty$.

## Source or original work

    Parrilo, Robertson and Saracino, On the asymptotic minimum number of monochromatic 3-term arithmetic progressions (2006 preprint), Section 5 and Theorem 5. Discussed under Erdős Problems 1186.

## Definitions and assumptions

    For each positive integer $n$, a two-colouring is any map $\{1,\ldots,n\}\to\{0,1\}$. Count each progression $(a,a+d,a+2d)$ once using integers $a\geq 1$ and $d\geq 1$ with $a+2d\leq n$. It contributes exactly when its three terms have the same colour. The normalization is by $n^2$.
