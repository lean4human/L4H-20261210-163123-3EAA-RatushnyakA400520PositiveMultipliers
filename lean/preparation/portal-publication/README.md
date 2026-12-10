# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ratushnyak’s positivity conjecture for OEIS A400520

## Original statement

    Prove that $a(n)>0$ for every $n\in\mathbb{N}$, including $n=0$, where $a(n)$ is the least admissible positive multiplier defined below, with failure value $-1$.

## Source or original work

    Alex Ratushnyak, The On-Line Encyclopedia of Integer Sequences, A400520 (2026), revision 22, NAME, OFFSET and COMMENTS. The entry credits Ratushnyak on 6 November 2026.

## Definitions and assumptions

    Take $\mathbb{N}=\{0,1,2,\ldots\}$. For $x\in\mathbb{N}$, $\operatorname{Sq}(x)$ means $x=s^2$ for some $s\in\mathbb{N}$, and $\operatorname{Tri}(x)$ means $2x=t(t+1)$ for some $t\in\mathbb{N}$.
    
    For $n,k\in\mathbb{N}$, define
    $$
    \begin{aligned}
    P(n,k) \iff {}&
      \bigl(\operatorname{Sq}(nk)\lor\operatorname{Sq}(nk+1)\bigr)\\
      &{}\land\bigl(\operatorname{Tri}(nk)\lor\operatorname{Tri}(nk+1)\bigr).
    \end{aligned}
    $$
    
    The choices between $nk$ and $nk+1$ are independent. Put $K_n=\{k\in\mathbb{N}\mid k\ge 1,\ P(n,k)\}$ and define the integer $a(n)$ by
    $$
    a(n)=
    \begin{cases}
    \min K_n,& K_n\ne\varnothing,\\
    -1,& K_n=\varnothing.
    \end{cases}
    $$
