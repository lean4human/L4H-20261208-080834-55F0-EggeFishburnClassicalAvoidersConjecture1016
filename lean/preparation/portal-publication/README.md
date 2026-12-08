# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.16 on the classical avoidance count printed with 3412

## Original statement

    A permutation $\pi$ of $[n]=\{1,\ldots,n\}$ is Fishburn if there are no indices $1\le i<i+1<j\le n$ with $\pi_i=\pi_j+1<\pi_{i+1}$. A permutation avoids a classical pattern if no subsequence has the same relative order as that pattern. The direct sum $\sigma\oplus\tau$ concatenates $\sigma$ with the entries of $\tau$ increased by the length of $\sigma$. A nonempty permutation is sum-indecomposable if it is never a direct sum of two nonempty permutations.
    
    Write $F_n^{\mathrm{ind}}(B)$ for the sum-indecomposable Fishburn permutations of length $n$ avoiding every pattern in $B$. Write $S_m(B)$ for the ordinary permutations of length $m$ avoiding every pattern in $B$. Egge’s Conjecture 10.16 compares $|F_n^{\mathrm{ind}}(2413,2431)|$, $|F_n^{\mathrm{ind}}(2431,3241)|$, and $|S_{n-1}(2413,3412,2143)|$. Conjecture 10.13 and Lemma 10.15 give the equality of the two Fishburn counts.
    
    The equality with the classical class, as printed in Conjecture 10.16, asserts that for every integer $n\ge 1$,
    $$|F_n^{\mathrm{ind}}(2431,3241)|=|S_{n-1}(2413,3412,2143)|.$$

## Source or original work

    Eric S. Egge, Pattern-Avoiding Fishburn Permutations and Ascent Sequences, arXiv:2208.01484v1 (2022), §10, Conjecture 10.16, p. 38, and the discussion on p. 39. Egge reports verification through n = 15. Callan, Mansour, and Shattuck list 77 ordinary avoiders at length 5 in Table 2, class 216, using the inverse basis. Brignall, Huczynska, and Vatter obtain A033321 in Example 6.4 for Av(2413,3142,2143).

## Definitions and assumptions

    $n$ ranges over all positive integers. At $n=1$ the classical class contains the empty permutation. The classical side uses all three forbidden patterns $2413,3412,2143$.
