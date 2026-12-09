# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peltomäki’s silver-slope abelian period set conjecture

## Original statement

    Let $\alpha=[0;\overline{2}]=\sqrt{2}-1$ and let $u$ be a Sturmian word of slope $\alpha$. For a finite binary word $w$, its Parikh vector counts its zeros and ones. An abelian period $m$ of $w$ is a positive integer for which $w$ can be written as a head, one or more blocks of length $m$ with a common Parikh vector, and a tail. The Parikh vectors of the head and tail are each componentwise at most the common vector and differ from it. The abelian period set $\mathcal{A}(u)$ consists of the least abelian period of each nonempty contiguous factor of $u$.
    
    Let $q_0=1$, $q_1=2$, and $q_{k+1}=2q_k+q_{k-1}$ for $k\ge 1$. The conjecture asserts that
    $$
    \mathcal{A}(u)
    = \{q_k : k\ge 0\}\cup\{2q_k : k\ge 0\}
      \cup\{q_k+q_{k-1} : k\ge 1\}.
    $$
    These families form $\mathcal{Q}^+_\alpha\cup\mathcal{M}_\alpha$ in the paper's notation.

## Source or original work

    Jarkko Peltomäki, “Abelian periods of factors of Sturmian words,” Journal of Number Theory 214 (2020), 251–285, DOI 10.1016/j.jnt.2020.04.007. arXiv:1905.06138v3, 22 April 2020. Conjecture 5.8, §5, arXiv:1905.06138v3, p. 24 (PDF page 24). The journal conjecture is on p. 283.

## Definitions and assumptions

    All Sturmian words of slope $\alpha$ have the same finite factors by §2.2. The Lean target uses the lower mechanical word with intercept zero, whose letter at position $j\ge 0$ is $\lfloor(j+1)\alpha\rfloor-\lfloor j\alpha\rfloor$. Heads and tails may be empty. Factor lengths range over all positive integers.
