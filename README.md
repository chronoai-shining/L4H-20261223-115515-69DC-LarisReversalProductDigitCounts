# Appending zeros and recurring digit counts in reversal products

## Original statement

For a positive integer $n$, reverse the digits in its usual decimal expansion and read the result as an integer $r(n)$. Discard leading zeros in the reversal. Let $a(n)$ be the number of distinct decimal digits in $n\,r(n)$.

For every integer $m\ge1$, $a(10^m n)=a(n)$ if $n\,r(n)$ contains a zero, and $a(10^m n)=a(n)+1$ otherwise. If $10\nmid n$, then $a(n)=a(r(n))$.

For $m\ge1$, $a(10^m)=2$. For each $n$ in $\{13,17,119,147,1069,1089,10396,14979\}$ and every integer $m\ge1$, $a(10^m n)=a(n)$.

Each integer $k$ from $2$ through $10$ occurs as $a(n)$ for arbitrarily large $n$.

## Source or original work

Tomas Laris stated the two identities and explained the infinite families using powers of ten and the first occurrences in A401895.

## Definitions and assumptions

Use the usual decimal expansion without padding. A zero appearing in the product counts as a digit. Multiple occurrences of a digit count once.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Distinct digits in the product of an integer and its decimal reversal

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401895.seq

Paper 6b2b5350ca2843b0b3995d4b / 5 / root

SHA-256: 12018c8498ca2af8919402e460b02bd04ff60a1cc5f0eb0605f8e2c9b5f11e6f

OEIS A401895, revision twelve, lines five to eight and eleven to fifteen, changes under appending zeros and reversing the input, and infinite recurrence

%N A401895 Number of distinct decimal digits in the product of n and its digit reversal.
%C A401895 The sequence counts the distinct decimal digits occurring in A061205(n). The first occurrences of the values 1 through 10 are at indices 1, 4, 13, 17, 119, 147, 1069, 1089, 10396, and 14979, respectively.
%C A401895 Every value from 2 through 10 occurs infinitely often.
%C A401895 For the values 3 through 10, the product at the first occurrence contains the digit 0, so by the formula below a(10^m*n) = a(n) for all m >= 1; for the value 2, a(10^m) = 2.
%C A401895 For 1 <= n < 10^6, a(n) = 1 only for n = 1, 2, 3. It is conjectured that these are the only such indices.
%H A401895 James C. McMahon, <a href="/A401895/b401895.txt">Table of n, a(n) for n = 1..10000</a>
%F A401895 a(n) = A043537(A061205(n)).
%F A401895 Let r(n) denote the decimal digit reversal of n.
%F A401895 For any n >= 1 and m >= 1, a(10^m*n) = a(n) if 0 occurs in n*r(n), and a(10^m*n) = a(n) + 1 otherwise.
%F A401895 If n is not divisible by 10, then a(n) = a(r(n)).
%e A401895 a(10) = 2 since 10*1 = 10 has two distinct digits, 0 and 1. Note that a(10) != a(r(10)) = a(1) = 1, so the symmetry a(n) = a(r(n)) requires that n is not divisible by 10.
