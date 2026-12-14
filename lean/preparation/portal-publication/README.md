# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjugacy decidability in HNN extensions of free groups with equal finite indices

## Original statement

    For every choice of $G$, $H$, $K$ and $\rho$ as specified below, is the conjugacy problem decidable in the HNN extension
    \[
    G*_{\rho}=\langle G,y\mid yhy^{-1}=\rho(h)\ \text{for all }h\in H\rangle?
    \]
    For each such extension, the requested algorithm must halt on every pair of finite words in a free basis of $G$, the stable letter $y$, and their inverses, and return yes exactly when the two words represent conjugate elements of $G*_{\rho}$.

## Source or original work

    Fırat Ateş, Relations among coset generators in Zappa–Szép products, arXiv preprint, version one, 2026. Section Seven, Problem Seven dot Four, the question about the HNN extension, page thirty-three.

## Definitions and assumptions

    Let $G$ be a finitely generated free group. Let $H,K\le G$ be subgroups with $[G:H]=[G:K]=m$ for an integer $m>1$, and let $\rho\colon H\overset{\sim}{\longrightarrow} K$ be any group isomorphism.
