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

## Source attribution

Authors: Ralf Stephan

Location: OEIS A104863, FORMULA, first sentence of Ralf Stephan’s November 15, 2010 comment. From the seventeenth term onward, he conjectures that each term is the sum of the terms two and four places earlier, plus one. NAME and OFFSET give the sequence definition and indexing.

Zak Seidov contributed the sequence in 2005. Ralf Stephan conjectured the recurrence in 2010. The OEIS entry records the sequence terms. The fixed TrureTuring theorem certifies a counterexample at the seventeenth term and refutes the universal recurrence.

Previous manuscript commit: `841da1ac011001967de0d475ec2ebec589b957a6`

## 中文题面

设 $a$ 为由以下递推定义的非负整数数列，下标从 $1$ 开始。

$$a(1)=10,\qquad a(2)=30,\qquad a(n)=\left\lfloor\sqrt{a(n-1)^2+a(n-2)^2}\right\rfloor\quad(n\ge 3).$$

对每个整数 $n\ge 17$，下列等式是否成立？

$$a(n)=a(n-2)+a(n-4)+1.$$

## Mathematical value

The question asks whether each term of the floor-square-root sequence, from the seventeenth term onward, is the sum of the two preceding terms whose indices have the same parity as the current index, plus one.

## 中文价值说明

该猜想询问，从平方根向下取整数列的第十七项起，每项是否等于下标与当前项同奇偶的前两项之和再加一。
