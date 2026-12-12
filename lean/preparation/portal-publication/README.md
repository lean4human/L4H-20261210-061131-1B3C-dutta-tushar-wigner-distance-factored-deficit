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
    Write $a(\sigma)=(|r_x(\sigma)|,|r_y(\sigma)|,|r_z(\sigma)|)$ and $s(\sigma)=\operatorname{sgn}(r_x(\sigma)r_y(\sigma)r_z(\sigma))$. Does there exist one real-valued function $F$ of the absolute Pauli expectation triple, with $f(\sigma)=F(a(\sigma))$, satisfying
    $$
    f(\sigma)\ge 0,\qquad f(\sigma)=0\ \Longleftrightarrow\ s(\sigma)\le 0
    $$
    for every single-qubit state $\sigma$, and
    $$
    D(\rho,\sigma)=C(\rho)f(\sigma)
    $$
    for every equatorial magic state $\rho$ and every single-qubit state $\sigma$ with $s(\sigma)>0$? An equatorial magic state satisfies $r_z(\rho)=0$ and $C(\rho)>0$.

## Source or original work

    Soumyojyoti Dutta and Tushar, A Phase-Space Geometric Measure of Magic in Qubit Systems, arXiv:2603.20792v4 (6 October 2026), DOI 10.48550/arXiv.2603.20792. Printed p. 9, §5.4, Conjecture 5.5 (Factored deficit), Eq. (20) and the following sentence specifying the factor. Printed p. 8, §5.2, defines the Bloch-product sign and deficit. Printed p. 3, §2.1, gives the stabilizer subgroup definition.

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
    The $n$-qubit Pauli group consists of tensor products of $I,X,Y,Z$ multiplied by phases in $\{1,-1,i,-i\}$. For each abelian subgroup of this group of order $2^n$ with a one-dimensional common $+1$ eigenspace, $\mathrm{Stab}_n$ contains the rank-one projector onto that eigenspace. These are all the elements of $\mathrm{Stab}_n$. The two-qubit polytope includes Wigner functions of entangled stabilizer states.

## Source attribution

Authors: Soumyojyoti Dutta, Tushar

Location: Printed p. 9, §5.4, Conjecture 5.5 (Factored deficit), Eq. (20) and the following sentence specifying the factor. Printed p. 8, §5.2, defines the Bloch-product sign and deficit. Printed p. 3, §2.1, gives the stabilizer subgroup definition.

Soumyojyoti Dutta and Tushar give numerical evidence on a meridian slice in §5.3 and pose the factored deficit conjecture in §5.4. Trureturing's fixed Lean refutation shows that two equatorial magic states force different factors at a common second state in the positive Bloch-product branch. A factor satisfying the full conjecture would satisfy both of those equations.

Previous manuscript commit: `4f062007176b905da5a7835a1dc63dfc1d388f96`

## 中文题面

对单量子比特密度矩阵 $\rho,\sigma$，在固定的 Wootters 乘积相空间框架中取 Wigner 距离 $C$，并定义张量积亏量
$$
D(\rho,\sigma)=(1+C(\rho))(1+C(\sigma))-1-C(\rho\otimes\sigma).
$$
记 $a(\sigma)=(|r_x(\sigma)|,|r_y(\sigma)|,|r_z(\sigma)|)$ 和 $s(\sigma)=\operatorname{sgn}(r_x(\sigma)r_y(\sigma)r_z(\sigma))$。作者询问是否存在一个以绝对 Pauli 期望值三元组为输入的实值函数 $F$，使得 $f(\sigma)=F(a(\sigma))$ 对每个单量子比特态 $\sigma$ 均满足
$$
f(\sigma)\ge 0,\qquad f(\sigma)=0\ \Longleftrightarrow\ s(\sigma)\le 0,
$$
且对每个赤道魔态 $\rho$ 和每个满足 $s(\sigma)>0$ 的单量子比特态 $\sigma$ 均有
$$
D(\rho,\sigma)=C(\rho)f(\sigma).
$$
赤道魔态满足 $r_z(\rho)=0$ 和 $C(\rho)>0$。

## 中文假设

密度矩阵为迹等于一的半正定矩阵。量词涵盖混合态。Pauli 期望值为 $r_j(\tau)=\operatorname{Tr}(\tau P_j)$，其中 $(P_x,P_y,P_z)=(X,Y,Z)$。

对 $a=(q,p)\in\mathbb F_2^2$，取相点算子
$$
A_a=\tfrac12\bigl(I+(-1)^pX+(-1)^{q+p}Y+(-1)^qZ\bigr).
$$
对 $n=1,2$，在相点 $\alpha=(a_1,\ldots,a_n)$ 处取 $A_\alpha=A_{a_1}\otimes\cdots\otimes A_{a_n}$，并记 $W_\tau(\alpha)=2^{-n}\operatorname{Tr}(\tau A_\alpha)$。所用距离为
$$
C(\tau)=\min_{w\in\operatorname{conv}\{W_\omega:\ \omega\in\mathrm{Stab}_n\}}
\sum_\alpha |W_\tau(\alpha)-w(\alpha)|.
$$
$n$ 量子比特 Pauli 群的矩阵由 $I,X,Y,Z$ 的张量积乘以 $\{1,-1,i,-i\}$ 中的相位得到。$\mathrm{Stab}_n$ 由以下秩一投影组成。对该群中阶为 $2^n$ 且共同 $+1$ 特征空间为一维的每个阿贝尔子群，取该特征空间上的正交投影。双量子比特多胞体包含纠缠稳定子态的 Wigner 函数。

## 中文来源说明

Soumyojyoti Dutta 与 Tushar，《A Phase-Space Geometric Measure of Magic in Qubit Systems》，arXiv:2603.20792v4（2026 年 10 月 6 日），DOI 10.48550/arXiv.2603.20792。印刷第 9 页第 5.4 节猜想 5.5（亏量因子化），式 (20) 及紧随其后的因子条件。印刷第 8 页第 5.2 节定义 Bloch 坐标乘积的符号和张量积亏量。印刷第 3 页第 2.1 节给出稳定子群定义。

## Mathematical value

The conjecture asks whether a single nonnegative factor determined by the absolute Pauli expectations of the second state accounts for the tensor-product deficit on the positive Bloch-product branch. The conjecture also specifies exactly where the factor vanishes.

## 中文价值说明

猜想询问在 Bloch 坐标乘积为正的分支上，张量积亏量能否由第二个态的绝对 Pauli 期望值所决定的同一非负因子给出，并指定该因子的全部零点。
