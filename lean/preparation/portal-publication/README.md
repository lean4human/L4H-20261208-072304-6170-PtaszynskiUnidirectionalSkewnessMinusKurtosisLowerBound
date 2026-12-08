# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ptaszyński’s sharp lower bound on skewness minus kurtosis in a unidirectional cycle

## Original statement

    Let $N\ge 2$ be the size of a finite unidirectional cycle with strictly positive forward rates $k=(k_1,\ldots,k_N)$. In the notation of the paper, $S$ is the ratio of the third to the first scaled winding-current cumulant and $K$ is the ratio of the fourth to the second. Define them from the reciprocal rate sums by
    
    $$
    R_j(k)=\sum_{i=1}^{N} k_i^{-j},\qquad
    S(k)=\frac{3R_2(k)^2}{R_1(k)^4}-\frac{2R_3(k)}{R_1(k)^3},\qquad
    K(k)=\frac{15R_2(k)^2}{R_1(k)^4}-\frac{20R_3(k)}{R_1(k)^3}+\frac{6R_4(k)}{R_1(k)^2R_2(k)}.
    $$
    
    Show that every such rate vector satisfies
    
    $$
    C=\frac{3(107-51\sqrt{17})}{2048},\qquad C\le S(k)-K(k).
    $$
    
    Show also that $C$ is the infimum of all values $S(k)-K(k)$ realized by these vectors across all finite cycle sizes. Equivalently, for every $\varepsilon>0$, some such finite cycle and rate vector satisfy $C\le S(k)-K(k)<C+\varepsilon$.

## Source or original work

    Krzysztof Ptaszyński, Bounds on skewness and kurtosis of steady state currents, Phys. Rev. E 106, 024119 (2022), DOI 10.1103/PhysRevE.106.024119, arXiv:2204.08421v4. arXiv:2204.08421v4, § III E 1, p. 8, Eq. (78), lower branch, and Fig. 6. See Eqs. (3)–(4) and Appendix Eqs. (A.1)–(A.14) for the cumulant ratios and the exceptional-rate family. Ptaszyński used numerical optimization to infer an extremal family with one forward rate $ak$ and all the others $k$. Assuming this family, he evaluated the lower endpoint as $N\to\infty$ with $a=A/N$ and $A=(5+\sqrt{17})/4$. The Appendix explicitly describes the proposed extremal topology as a numerical conjecture. Equation (78) and Fig. 6 use $S-K$. Section III A, Eq. (23), prints $K-S$ with the same rounded endpoint values. This question follows Eq. (78).

## Definitions and assumptions

    $N$ ranges over all natural numbers at least two. The same arbitrary strictly positive real rate vector $k$ supplies both ratios, with repeated rates counted with their multiplicities. The $N=2$ model has two oriented stages with channel labels and one marked winding crossing.
