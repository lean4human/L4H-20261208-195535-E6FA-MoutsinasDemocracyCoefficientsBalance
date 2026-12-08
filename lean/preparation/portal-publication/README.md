# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Moutsinas et al., Conjecture 3.6, second bullet on democracy coefficients and balance

## Original statement

    For every weakly connected weighted simple directed graph $G$, does $\eta_f(G)=\eta_b(G)=1$ hold if and only if $d_i=\delta_i$ at every vertex $i$?

## Source or original work

    Giannis Moutsinas, Choudhry Shuaib, Weisi Guo, Stephen Jarvis. Graph hierarchy: a novel framework to analyse hierarchical structures in complex networks. Scientific Reports 11, 13943 (2021). DOI: 10.1038/s41598-021-93161-4. Conjecture 3.6, second bullet. arXiv v4, p. 9. Scientific Reports, p. 5. The definitions are in §§2–3. The journal's formula for the backward levels agrees with the variational definition in arXiv v4.

## Definitions and assumptions

    Take a finite simple digraph with nonnegative real adjacency entries $a_{ij}$, where $a_{ij}>0$ is the weight of the arc $i\to j$, and $a_{ii}=0$. Opposite arcs may coexist. Weak connectivity means connectivity after forgetting arc directions. Let $d_i=\sum_j a_{ji}$ and $\delta_i=\sum_j a_{ij}$. The forward vector $g$ has minimum Euclidean norm among the minimizers of $\|(\operatorname{diag}(d)-A)^{\mathsf T}x-d\|_2$. The backward vector $\gamma$ has minimum Euclidean norm among the minimizers of $\|(\operatorname{diag}(\delta)-A)x-\delta\|_2$. For $W=\sum_{i,j}a_{ij}>0$, the coefficients are $\eta_f=1-\sum_{i,j}a_{ij}(g_j-g_i)/W$ and $\eta_b=1-\sum_{i,j}a_{ij}(\gamma_i-\gamma_j)/W$. For an empty arc set, use mean zero, as in the paper's convention for empty means in Definition 3.7.
