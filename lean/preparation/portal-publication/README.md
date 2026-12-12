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

## Source attribution

Authors: loning

Location: First checklist item, the local law for the exact cell with a phase-uniform remainder. 核对清单第一项，精确胞元的相位一致局部余项。

loning supplied the subsequent written proof in the same issue thread. Theorem, first displayed estimate, and the proof from the symbol and its Fourier coefficients through the adjacent-cell blocks. loning 在同一议题的后续评论中给出了书面证明。定理的第一个估计，以及证明中从符号及其傅里叶系数到相邻胞元块的各节。

Previous manuscript commit: `904ab400116779ee5afbdfd54b5dfdfd5cefa275`

## 中文题面

证明存在绝对常数 $C\ge0$，使对所有 $b\ge1$ 和 $\theta\in\mathbb R$，精确胞元差算子属于迹类，且
$$\big|\|F_b(\theta)-C_0(b)\|_1-\log(1+b)\big|\le C.$$
