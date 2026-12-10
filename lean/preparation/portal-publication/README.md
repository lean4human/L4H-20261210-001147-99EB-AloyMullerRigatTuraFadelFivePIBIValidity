# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Validity of the five three-outcome permutationally invariant Bell inequalities of Aloy–Müller-Rigat–Tura–Fadel

## Original statement

    In the $(N,2,3)$ Bell scenario, define the five symmetrized observables of Eqs. (14)–(18) by
    $$\begin{aligned}
    \widetilde P_0&=P_{0\mid0}+P_{0\mid1}+P_{1\mid0}+P_{1\mid1},\\
    \widetilde P_{00}&=P_{00\mid00}+P_{00\mid11}+P_{11\mid00}+P_{11\mid11},\\
    \widetilde P_{01}&=P_{01\mid01}+P_{10\mid01},\\
    \widetilde P_{10}&=P_{00\mid01}+P_{11\mid01},\\
    \widetilde P_{11}&=P_{01\mid00}+P_{01\mid11}.
    \end{aligned}$$
    
    Prove or disprove that, for every integer $N>3$ and every finite local hidden-variable model as specified below, the Bell inequality in Eq. (20)
    $$B=\alpha_1\widetilde P_0+\alpha_2\widetilde P_{00}+\alpha_3\widetilde P_{01}+\alpha_4\widetilde P_{10}+\alpha_5\widetilde P_{11}+\beta_c\ge0$$
    holds for every coefficient row of Table III.
    $$\begin{array}{c|rrrrrr}
     k&\alpha_1&\alpha_2&\alpha_3&\alpha_4&\alpha_5&\beta_c\\\hline
     1&1&1&0&-2&0&0\\
     2&1&1&-2&-2&2&0\\
     3&-2&1&2&2&0&4\\
     4&-6&1&4&4&2&12\\
     5&-6&1&4&0&0&24
    \end{array}$$

## Source or original work

    Albert Aloy, Guillem Müller-Rigat, Jordi Tura and Matteo Fadel, Deriving three-outcome permutationally invariant Bell inequalities, arXiv:2406.11792v1 (17 June 2024), Entropy 26 (2024), 816. DOI 10.3390/e26100816. §III.A, pp. 5–6, Eqs. (14)–(20), the last paragraph of p. 5 continuing onto p. 6, and Table III (all five rows).

## Definitions and assumptions

    Let $N>3$ be an integer. Each of the $N$ parties $i$ has two measurement inputs $x\in\{0,1\}$ and three possible outcomes $a\in\{0,1,2\}$. Use the finite local hidden-variable representation of the classical correlations in Eq. (3), with a finite set $L$ of hidden variables, weights $w_\lambda\in\mathbb R$ and local response probabilities $p_{\lambda,i}(a\mid x)\in\mathbb R$. Require
    $$w_\lambda\ge0,\qquad \sum_{\lambda\in L}w_\lambda=1,$$
    $$p_{\lambda,i}(a\mid x)\ge0,\qquad \sum_{a=0}^{2}p_{\lambda,i}(a\mid x)=1$$
    for every $\lambda,i,x,a$ in their respective domains. Conditional on $\lambda$ the parties' response probabilities factorize. The response probabilities may vary with the party. Define the permutationally invariant one- and two-party observables of Eqs. (6)–(7) by
    $$P_{a\mid x}=\sum_{\lambda\in L}w_\lambda\sum_{i=1}^{N}p_{\lambda,i}(a\mid x),$$
    $$P_{ab\mid xy}=\sum_{\lambda\in L}w_\lambda\sum_{i=1}^{N}\sum_{\substack{1\le j\le N\\j\ne i}}p_{\lambda,i}(a\mid x)p_{\lambda,j}(b\mid y).$$
    The two-party sum runs over ordered pairs of distinct parties.
