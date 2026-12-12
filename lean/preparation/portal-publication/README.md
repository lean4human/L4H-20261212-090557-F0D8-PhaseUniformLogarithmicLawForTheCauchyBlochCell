# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Phase-uniform logarithmic trace-norm law for the Cauchy Bloch cell

## Original statement

    Prove that there is an absolute $C\ge 0$ such that for all $b\ge1$ and all $\theta\in\mathbb R$, the exact cell difference is trace class and
    $$\big|\|F_b(\theta)-C_0(b)\|_1-\log(1+b)\big|\le C.$$

## Source or original work

    loning, Trureturing Books, issue 10021, 2026. First checklist item, the local law for the exact cell with a phase-uniform remainder.

## Definitions and assumptions

    Use complex Lebesgue $L^2(0,b)$ for $b>0$. Write $e_\xi(x)=e^{i\xi x}$ and let $e_\xi\otimes e_\xi$ act by $f\mapsto e_\xi\langle e_\xi,f\rangle$, with the inner product linear in its second argument. With $\xi_j=(\theta+2\pi j)/b$, define
    $$F_b(\theta)=\frac{2\pi}{b}\sum_{\substack{j\in\mathbb Z\\\xi_j>0}}e^{-\xi_j}(e_{\xi_j}\otimes e_{\xi_j}).$$
    The strict frequency cutoff applies also at the phase seam. Let $C_0(b)$ have kernel $[1-i(x-y)]^{-1}$ on the cell. Write $\|\cdot\|_1$ for the full trace norm and use natural logarithms.
