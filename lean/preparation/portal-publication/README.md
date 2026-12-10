# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ralf Stephan’s recurrence conjecture for the floor-square-root sequence OEIS A104863

## Original statement

    Let $a$ be the sequence of nonnegative integers indexed by positive integers and defined by the following recurrence.
    
    $$a(1)=10,\qquad a(2)=30,\qquad a(n)=\left\lfloor\sqrt{a(n-1)^2+a(n-2)^2}\right\rfloor\quad(n\ge 3).$$
    
    Does the following identity hold for every integer $n\ge 17$?
    
    $$a(n)=a(n-2)+a(n-4)+1.$$

## Source or original work

    Zak Seidov, The On-Line Encyclopedia of Integer Sequences, A104863 (March 28, 2005, bibkey:seidov2005a104863). Ralf Stephan’s conjecture appears in FORMULA, November 15, 2010. https://oeis.org/A104863

## Definitions and assumptions

    The square root is nonnegative and the floor rounds down to an integer. The Lean sequence sets $a(0)=0$ to extend the definition to all natural indices. The defining recurrence starts at $n=3$, and every sequence index in the conjecture is at least $13$.
