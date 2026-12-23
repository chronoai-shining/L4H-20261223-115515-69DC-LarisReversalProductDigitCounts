# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Appending zeros and recurring digit counts in reversal products

## Original statement

    For a positive integer $n$, reverse the digits in its usual decimal expansion and read the result as an integer $r(n)$. Discard leading zeros in the reversal. Let $a(n)$ be the number of distinct decimal digits in $n\,r(n)$.
    
    For every integer $m\ge1$, $a(10^m n)=a(n)$ if $n\,r(n)$ contains a zero, and $a(10^m n)=a(n)+1$ otherwise. If $10\nmid n$, then $a(n)=a(r(n))$.
    
    For $m\ge1$, $a(10^m)=2$. For each $n$ in $\{13,17,119,147,1069,1089,10396,14979\}$ and every integer $m\ge1$, $a(10^m n)=a(n)$.
    
    Each integer $k$ from $2$ through $10$ occurs as $a(n)$ for arbitrarily large $n$.

## Source or original work

    Tomas Laris stated the two identities and explained the infinite families using powers of ten and the first occurrences in A401895.

## Definitions and assumptions

    Use the usual decimal expansion without padding. A zero appearing in the product counts as a digit. Multiple occurrences of a digit count once.
