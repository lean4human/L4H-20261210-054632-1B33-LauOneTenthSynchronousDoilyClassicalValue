# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classical value of Lau’s one-tenth synchronous doily game

## Original statement

    In Lau’s $p$-synchronous doily game, the questions are the fifteen equations $E_0,\ldots,E_{14}$ in Boolean variables $V_0,\ldots,V_{14}$. The triples below list the variable indices in each equation. The sum of the three bits modulo $2$ must be $0$ on $E_0,\ldots,E_{11}$ and $1$ on $E_{12},E_{13},E_{14}$.
    
    $$
    \begin{array}{lll}
    E_0:(0,3,6)& E_1:(1,3,7)& E_2:(2,3,8)\\
    E_3:(0,4,9)& E_4:(1,4,10)& E_5:(2,4,11)\\
    E_6:(0,5,12)& E_7:(1,5,13)& E_8:(2,5,14)\\
    E_9:(6,11,13)& E_{10}:(10,12,8)& E_{11}:(14,7,9)\\
    E_{12}:(6,10,14)& E_{13}:(11,12,7)& E_{14}:(13,8,9)
    \end{array}
    $$
    
    With probability $1-p$ the referee samples uniformly from the $90$ ordered pairs of equations sharing exactly one variable. With probability $p$ the referee samples uniformly from the $15$ diagonal pairs $(E_i,E_i)$. Alice and Bob each receive their own equation and return a three-bit assignment to its variables. They win if both assignments satisfy their equations and agree on every shared variable. On a diagonal pair this requires identical triples.
    
    The classical value is the maximum winning probability over all pairs of deterministic local answer functions $A,B\colon\{0,\ldots,14\}\to\{0,1\}^3$. Is this value exactly $22/25$ when $p=1/10$?

## Source or original work

    Tony Lau, Beyond the Magic Square Game: Widening the Gap for Two Bell States. arXiv:2603.20748v2 (31 August 2026), DOI 10.48550/arXiv.2603.20748. §5, p. 20, the first open question and its candidate value at p = 1/10. The game is in Definition 4.1, p. 15, and the equations are in Table 3, p. 6.

## Definitions and assumptions

    The two local answer functions may differ. Every Boolean triple is an allowed answer. A triple that violates the parity of the received equation causes a loss on that question pair.
