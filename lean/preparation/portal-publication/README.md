# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pólya’s torsional rigidity conjecture for equilateral pentagons

## Original statement

    Let $R$ be the interior of a regular pentagon of area one. Prove or disprove that every equilateral pentagon $P$ of area one satisfies
    $$\rho(P)\leq \rho(R).$$

## Source or original work

    Adam Kraus and Brian Simanek, New Perspectives on Torsional Rigidity and Polynomial Approximations of Z-bar, first preprint version, 2023. The final sentence of Section Three on page thirteen states the conjecture for the equilateral class described on page three.

## Definitions and assumptions

    A pentagon is the bounded interior of a simple closed polygonal curve with exactly five sides. Equilateral means that its five Euclidean side lengths are equal. The comparison includes both convex and nonconvex pentagons.
    
    For each such domain $\Omega\subset\mathbb C$, use the paper’s Bergman-space formula for torsional rigidity
    $$\rho(\Omega)=\inf_{f\in A^2(\Omega)}\int_{\Omega}\lvert\overline z-f(z)\rvert^2\,dA(z),\qquad
    A^2(\Omega)=\left\{ f:\Omega\to\mathbb C \;\middle|\; f\text{ is holomorphic and }\int_{\Omega}|f(z)|^2\,dA(z)<\infty \right\}.$$
    Here $dA$ is planar Lebesgue area measure.
