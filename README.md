# Moving-shift Erdős–Kac · 移动位移的二维局部极限定理

**How often do two prime-factor counts hit prescribed integers simultaneously?** There is an absolute $c>0$. For every fixed modulus $\ell\ge1$ and all sufficiently large real $X$, write $U=\log\log X$. Choose $1\le h\le \exp(c\sqrt U)$ integral, any residue $b$ modulo $\ell$, any integers $k_1,k_2$, and independently choose $F_i$ from $\omega$ (distinct prime factors) and $\Omega$ (with multiplicity). Then

$$
\frac{\ell}{X}\#\{1\le n\le X:n\equiv b\bmod\ell,\ F_1(n)=k_1,\ F_2(n+h)=k_2\}
=\frac{\exp(-D)}{2\pi U}+O_\ell(U^{-9/8}),
\qquad D=\frac{(k_1-U)^2+(k_2-U)^2}{2U}.
$$

**给定两个整数，两个位置的素因子个数同时命中的频率是多少？** 存在绝对常数 $c>0$。对每个固定正整数模数 $\ell$ 和每个充分大的实数截点 $X$，上式对所有允许的整数位移 $1\le h\le\exp(c\sqrt U)$、所有余数类和整数格点一致成立。两端各自可数不同素因子或计入重数，共四种组合。余数无需与模数互素。模数随 $X$ 增长和零位移均超出结论。

For $0<\delta<1/8$ and $D\le (1/8-\delta)\log U$ the relative error is $O_\ell(U^{-\delta})$. The uniform absolute bound continues to hold outside the central window. 在这一中心窗内可把绝对误差转为相对误差，窗外保留绝对误差。

## Proof route · 证明入口

* [Chinese manuscript](papers/moving-shift-joint-erdos-kac.zh.md) and [application modules](lean/Item4). The proof transfers a joint kernel on progressions, controls the frequency tail, then unsmooths the count.
* [Lean entry](lean/Results.lean) gives `ElliottItem4.moving_shift_joint_erdos_kac_unconditional` and `moving_shift_joint_erdos_kac_relative_unconditional`. [Audit.lean](Audit.lean) rechecks the expanded statements.
* [Andreevski](https://arxiv.org/abs/2610.28328) considers the joint local law at adjacent arguments on a set of scales. [Visio-Vanitas](https://github.com/Visio-Vanitas/all-scales-eps-elliott/blob/c0eb4c84dda75f7c2baaa7927cfa5b72f695a960/lean/AllScalesEPSElliott/UnconditionalMain.lean) supplies the analytic framework, including adjacent joint and moving-difference laws. This application keeps both coordinates while allowing the shift to increase on a fixed progression.

## Provenance · 来源

[lXiaoSel1](https://github.com/lXiaoSel1/two-point-local-limit-notes/tree/598e10eeda73b06aba70b5e33b9f24559de9fd4d) published the application manuscripts by 2026-12-11 05:50 UTC. The joint [Goldbach-Proofs integration](https://github.com/Goldbach-Proofs/two-point-local-limit-notes/commit/77808b9c2e9059f106b15d7fb638f53d0da4db10) was pushed at 2026-12-12 13:10:52 UTC. This focused edition adapts the [pinned integration](https://github.com/Goldbach-Proofs/two-point-local-limit-notes/tree/da4a4ce6d9eb74be5c6d1ab08d2b23403bc42d86). Its four analytic hypotheses are supplied by [proved declarations](https://github.com/Visio-Vanitas/all-scales-eps-elliott/blob/c0eb4c84dda75f7c2baaa7927cfa5b72f695a960/lean/AllScalesEPSElliott/Community/AllDischargedInputs.lean). The community application lemmas are credited separately to Hengbote and nero-oss in [CREDITS.md](CREDITS.md).

本仓把原合卷中的这条结论单独整理出来。原稿与证明作者保留署名。四项解析输入均有证明，终点定理没有留下待传入的解析假设。中英文说明与源码按同一口径给出。这里不主张重新取得优先权。

The dependency map contains 342 project modules apart from the entry and audit files. The download script verifies 329 pinned external sources against SHA-256 before writing them. The external sources retain their original terms.

## Verification and citation · 复核与引用

Lean 4.36.0 · [Mathlib fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). Use an isolated checkout with Lean installed through elan. The project pins the dependencies in [lake-manifest.json](lake-manifest.json).

~~~sh
python scripts/fetch.py
python scripts/fetch.py --check
lake exe cache get
lake build
lake env lean --trust=0 -s65536 Audit.lean
~~~

[Audit.lean](Audit.lean) imports the result separately. [Verification record](verification.json) lists the tested files, source hashes, exit codes and inferred axioms. Each recorded declaration uses only `propext`, `Classical.choice` and `Quot.sound`. The tests used the pinned local Mathlib build. For this edition the application entry and audit were compiled anew, with the reachable dependencies reused after matching both their source and compiled object hashes. These records cover the formal statements. Human peer review and global priority are separate questions.

[贡献与上游来源](CREDITS.md) · [逐模块来源](sources.json) · [文件哈希](SHA256SUMS)。引用时请注明证明作者、本文对应的定理名和所用 Git 提交。独立导入审计只记录列出的声明，三条标准公理以外未见额外公理。
