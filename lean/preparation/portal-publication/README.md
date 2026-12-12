# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Positive-branch factorization of the Wigner-distance deficit (Dutta–Tushar, Conjecture 5.5)

## Original statement

    For single-qubit density matrices $\rho,\sigma$, use the Wigner distance $C$ in the fixed Wootters product frame and define the tensor-product deficit by
    $$
    D(\rho,\sigma)=(1+C(\rho))(1+C(\sigma))-1-C(\rho\otimes\sigma).
    $$
    Does there exist one real-valued function $f$ of the second state such that
    $$
    D(\rho,\sigma)=C(\rho)f(\sigma)
    $$
    for every equatorial magic state $\rho$ and every single-qubit state $\sigma$ whose Bloch-coordinate product is positive? Here equatorial magic means $r_z(\rho)=0$ and $C(\rho)>0$. The condition on $\sigma$ is $r_x(\sigma)r_y(\sigma)r_z(\sigma)>0$.

## Source or original work

    Soumyojyoti Dutta and Tushar, A Phase-Space Geometric Measure of Magic in Qubit Systems, arXiv:2603.20792v4 (6 October 2026), DOI 10.48550/arXiv.2603.20792. Printed p. 9, §5.4, Conjecture 5.5 (Factored deficit), Eq. (20), the factorization for equatorial magic states and a second state with positive Bloch-coordinate product.

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. The quantifiers include mixed states. The Pauli expectations are $r_j(\tau)=\operatorname{Tr}(\tau P_j)$ for $(P_x,P_y,P_z)=(X,Y,Z)$.
    
    For $a=(q,p)\in\mathbb F_2^2$, use the phase-point operator
    $$
    A_a=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr).
    $$
    For $n=1,2$, set $A_\alpha=A_{a_1}\otimes\cdots\otimes A_{a_n}$ at $\alpha=(a_1,\ldots,a_n)$ and $W_\tau(\alpha)=2^{-n}\operatorname{Tr}(\tau A_\alpha)$. The distance is
    $$
    C(\tau)=\min_{w\in\operatorname{conv}\{W_\omega:\ \omega\in\mathrm{Stab}_n\}}
    \sum_\alpha |W_\tau(\alpha)-w(\alpha)|.
    $$
    Here $\mathrm{Stab}_n$ consists of the rank-one projectors onto the common $+1$ eigenspaces of abelian subgroups of order $2^n$ in the $n$-qubit Pauli group. The Pauli group consists of tensor products of $I,X,Y,Z$ multiplied by phases in $\{1,-1,i,-i\}$. The two-qubit polytope includes Wigner functions of entangled stabilizer states.

## Source attribution

Authors: Soumyojyoti Dutta, Tushar

Location: Printed p. 9, §5.4, Conjecture 5.5 (Factored deficit), Eq. (20), the factorization for equatorial magic states and a second state with positive Bloch-coordinate product.

Dutta and Tushar give numerical evidence on a meridian slice in §5.3 and propose the factorization in Eq. (20), with extra conditions on the factor. TrureTuring’s fixed Lean declaration refutes the existence of a factor depending only on the second state. This also refutes Eq. (20) with the paper’s extra conditions.

Previous manuscript commit: `d3c81e062e4c1bbd3da3797f28e44e3b64f99a55`

## 中文题面

对单量子比特密度矩阵 $\rho,\sigma$，在固定的 Wootters 乘积相空间框架中取 Wigner 距离 $C$，并定义张量积亏量
$$
D(\rho,\sigma)=(1+C(\rho))(1+C(\sigma))-1-C(\rho\otimes\sigma).
$$
是否存在一个只依赖第二个态的实值函数 $f$，使得对每个赤道魔态 $\rho$ 和每个 Bloch 坐标乘积为正的单量子比特态 $\sigma$，均有
$$
D(\rho,\sigma)=C(\rho)f(\sigma)?
$$
其中，赤道魔态满足 $r_z(\rho)=0$ 和 $C(\rho)>0$，而 $\sigma$ 满足 $r_x(\sigma)r_y(\sigma)r_z(\sigma)>0$。
