# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Murthy’s conjecture on the zero indices of OEIS A110454

## Original statement

    For a positive integer $n$, concatenate the parts of each partition of $n$ into distinct positive integers, in every possible order, using their usual decimal representations. Let $a(n)$ be the largest composite value greater than $4$ that arises this way, and set $a(n)=0$ if no such value arises. Determine whether $a(n)=0$ holds exactly for $n\in\{1,2,4\}$.

## Source or original work

    Amarnath Murthy, The On-Line Encyclopedia of Integer Sequences, entry A110454 (August 4, 2005), COMMENTS. The MAPLE routine contributed by R. J. Mathar (February 8, 2008) specifies the eligibility test.

## Definitions and assumptions

    The one-part partition $(n)$ is included. Each part contributes its entire decimal representation without leading zeros. A value $m$ is eligible exactly when $m>4$ and $m$ is composite, as specified by Mathar’s Maple program.
