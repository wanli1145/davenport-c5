# Mixing selections in a rank-three Davenport problem

**Research draft v4.0.0** · Deposited by [@wanli1145](https://github.com/wanli1145) · [Release and checksums](https://github.com/wanli1145/davenport-c5/releases/tag/v4.0.0)

[English paper, 10 pages](mixing/paper/main.pdf) · [LaTeX](mixing/paper/main.tex) · [Verification guide](mixing/README.txt) · [Standalone package](https://github.com/wanli1145/davenport-c5/releases/download/v4.0.0/Davenport-mixing-standalone-draft.zip)

For odd primes $p$ tending to infinity, this draft studies hypothetical zero-sum-free sequences of length $4p-2$ over $C_p^2\oplus C_{2p}$. It assumes integer lifts with a common parity rule and total height $O(p)$.

- **Finite support up to $o(p)$ exceptions.** If the largest height outside a bounded number of positions is $o(p)$, Corollary 1.2 allows the remaining columns to point in arbitrary directions. Along a subsequence one can choose new counterexamples with all but $o(p)$ positions in a fixed finite set. Theorem 1.1 treats a larger set of reserved positions under a condition on their subset sums.
- **Geometry of a possible obstruction.** With only the common parity rule and total height bound, Theorem 8.1 describes the limiting support of an extremal family if the finite reduction fails. Apart from finitely many points, this support lies on finitely many rational affine planes $f_j=1$. Corollary 8.2 gives $\sum_j\max(0,f_j(v))\le 1$ for every point $v$ of that support.

**The upper bound for this family and the general rank-three conjecture remain open in this work.** The Python tests check finite examples. The Lean file verifies one interval estimate in Lemma 4.2. Generative AI contributed substantially to the arguments, code and writing. Independent human verification, peer review and a systematic priority check are pending. No paper authors have been assigned.

本版为未投稿的 AI 辅助研究草稿，给出带条件的有限支撑归约及归约失败时的必要条件。尚未解决该素数族或一般秩三 Davenport 猜想。仅标注 GitHub 发布账号，暂不列论文作者。

---

## Earlier paper · Finite differences and Davenport constants in rank three

**Research draft v3.0.0** · Deposited by [@wanli1145](https://github.com/wanli1145) · [Release and checksums](https://github.com/wanli1145/davenport-c5/releases/tag/v3.0.0)

[English paper, 16 pages](layers/paper/main.pdf) · [LaTeX](layers/paper/main.tex) · [Results and verification](layers/README.md) · [Characteristic-five supplement](layers/firstlayer.md) · [Reproducibility package](https://github.com/wanli1145/davenport-c5/releases/download/v3.0.0/Davenport-layers-v3-reproducibility.zip)

For $q=p^h$, $h\ge 1$, and $a\mid b$, this draft studies $G=C_q\oplus C_{qa}\oplus C_{qb}$. It gives arguments for $D(G)=q(1+a+b)-2$ and $\nu_p(G)=\nu(G)=D(G)-2$ in several infinite families, including $p^3\mid a$ for every prime and $5\mid a$ at $p=5$. The latter uses a computer-assisted argument. The [full list of conditions and dependencies](layers/README.md) includes the two primes for which Corollary 6.1 uses external computational results.

**The unrestricted conjecture remains open in this work.** Generative AI contributed substantially to the mathematics, code, checks and writing. Human verification and peer review are pending. The Lean checks concern limited subclaims. No paper authors have been assigned.

本次公开研究草稿及复验材料，涉及若干无限子族，尚未证明一般秩三 Davenport 猜想。仅标注发布账号，暂不列论文作者。稿件使用生成式 AI 辅助，尚待独立人工复核，未投稿、未经同行评审。

---

## Earlier paper · Integral zero-sum identities in rank three and periodicity of incidence thresholds

**Research draft v2.0.0** · Deposited by [@wanli1145](https://github.com/wanli1145) · [Release and checksums](https://github.com/wanli1145/davenport-c5/releases/tag/v2.0.0)

[English paper, 17 pages](paper/main.pdf) · [LaTeX](paper/main.tex) · [Offline reproducibility package](https://github.com/wanli1145/davenport-c5/releases/download/v2.0.0/Davenport-C5-v2-reproducibility.zip) · [Verification guide](paper/README.md)

The draft presents a computer-assisted result on $C_5^3$ and a separate periodicity theorem for finite abelian groups over fields. Generative AI contributed substantially to the mathematics, code, checks and writing. The depositing account identifies the publisher of the files. No paper authors have been assigned. Independent human verification and journal peer review are pending.

### What changes in v2

- **Sharp integer weights.** For $t\ge 1$, among sequences of $5t+13$ terms over $C_5^3$, the largest minimum sum of absolute integral weights in a degree-$t$ identity is $2^{t+2}-1$. The upper bound uses the finite computation. Section 5 gives an explicit extremal sequence at every modulus, without claiming a universal upper bound at larger moduli.
- **Periodicity.** Write the group exponent as $mq$, with $q$ the full power of the field characteristic dividing it, or $q=1$ in characteristic zero. The draft shows that the incidence threshold eventually equals $mt$ plus a function of $t$ modulo $q$. Section 2 is independent of the enumeration.
- **Exact oscillation.** For odd $m>1$ in characteristic two, Theorem 6.4 gives $\kappa_{2h+r}(C_{2m})=2m(h+1)+r$ for $h\ge0$ and $r=0,1$. The correction has least period two.
- **Further constructions.** Section 7 gives a character criterion over odd moduli and a sufficient condition for repeated directions in arbitrary finite abelian groups.

### The Davenport application

For every prime $p\ne5$ and integers $0\leq a\leq b\leq c$, the draft proposes

$$
D(C_{5p^a}\oplus C_{5p^b}\oplus C_{5p^c})=5(p^a+p^b+p^c)-2.
$$

Here $D(G)$ is the least length forcing a nonempty zero-sum subsequence of a sequence in the finite abelian group $G$. The three cyclic factors may have different orders. The general rank-three conjecture remains outside this claim.

The main intermediate statement concerns every integer $t\geq0$. Given any indexed sequence of $5t+13$ elements of $C_5^3$, let $\mathcal Z$ consist of its nonempty zero-sum position sets. The draft constructs integer weights satisfying

$$
\sum_{E\in\mathcal Z} w_E=1,\qquad
\sum_{E\in\mathcal Z,\ E\supseteq J}w_E=0 \quad (1\leq |J|\leq t).
$$

This is the proposed $m=5$ extension of [Pop, Rad and Țurcaș, Theorem B](https://arxiv.org/abs/2611.20197), whose incidence identities and transfer principle provide the starting point. Their Theorem B treats $m=2,3,4$. We make no claim of priority over other work.

### Finite proof and verification

Append the negative total to make a zero-sum sequence. Changing the deleted position preserves the moment conditions by signed complementation. A short zero-sum block then permits induction. For the remaining low degrees, remove $t-1$ disjoint zero-sum blocks and cover the remainder with $2r+1$ proper zero-sum blocks, each position appearing exactly $r$ times. Orienting the blocks at a deleted position supplies the first moments. Successively restoring the removed blocks raises the degree. A group-algebra argument transfers the resulting identity to the stated family.

| Completed length | Normalized words | Representatives requiring certificates | Deletions checked |
|---:|---:|---:|---:|
| 19 | 1,714,217 | 101,822 | 1,934,618 |
| 24 | 115,459 | 5,764 | 138,336 |
| 29 | 147 | 3 | 87 |

At length 19 the verifier can also accept a direct partition into blocks of sizes 6, 6 and 7. It separately checks the rank-at-most-two case and the short zero-sum bound at length 33. The [coverage checker](davenport/cover/check.cpp) expands representatives and traverses normalized words independently of the [generator](davenport/enumeration/scan.cpp). The [integer checker](davenport/linear/verify.py) verifies every deletion. An [alternative Fourier construction](davenport/structural/README.md) uses the same classification.

From the repository root, use Python 3.10 or later and a C++17 compiler supporting unsigned 128-bit integers.

```sh
python3 -IB paper/verify.py --full
```

This runs five supplementary checks, verifies the pinned data, regenerates the lists and checks both certificate constructions. Add `--lean lean` for the five auxiliary Lean 4.36.0 files. Those files do not formalize the full enumeration or the main theorems. See the [reference run](paper/verification.log) for comparison.

### Version history

The [original Chinese draft](davenport/证明稿.md) and the [v1.0.0 release](https://github.com/wanli1145/davenport-c5/releases/tag/v1.0.0) remain available. The 39 files under `davenport/` are unchanged from [the first commit](https://github.com/wanli1145/davenport-c5/tree/70b11b36deb29a682a96880be9a908b31aead8b1). The English revision and additional results are recorded separately in v2.0.0.

### 中文说明

[英文修订稿](paper/main.pdf)新增全阶整数权范数的精确极值、任意有限阿贝尔群上关联阈值的最终周期性，以及特征 2 下循环群的精确公式。[首版中文稿](davenport/证明稿.md)及复验材料保留原样。发布账号为 @wanli1145，暂不列论文作者。研究使用了生成式 AI，全文尚待独立人工复核，未经过期刊同行评审，Lean 仅覆盖局部结论。
