# Integral zero-sum identities for $C_5^3$ and Davenport constants in rank three

**First public research draft · v1.0.0 · Released by [@wanli1145](https://github.com/wanli1145)**

[Full manuscript in Chinese](davenport/证明稿.md) · [Offline MathML edition](https://github.com/wanli1145/davenport-c5/releases/download/v1.0.0/Davenport-C5-manuscript.html) · [Proof package](https://github.com/wanli1145/davenport-c5/releases/download/v1.0.0/Davenport-C5-proof.zip) · [Reproduction guide](davenport/README.md)

This repository records a proposed computer-assisted proof. It has not undergone journal peer review. The Lean files cover selected statements. The exhaustive search and the complete upper bound have **not** been verified end to end in Lean. The publishing account identifies the depositor. No paper author list is assigned in this version.

## Main claim

For every prime $p>5$ and integers $0\leq a\leq b\leq c$, the draft proposes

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

## Proof and verification

Append the negative total to make a zero-sum sequence. Changing the deleted position preserves the moment conditions by signed complementation. A short zero-sum block then permits induction. For the remaining low degrees, remove $t-1$ disjoint zero-sum blocks and cover the remainder with $2r+1$ proper zero-sum blocks, each position appearing exactly $r$ times. Orienting the blocks at a deleted position supplies the first moments. Successively restoring the removed blocks raises the degree. A group-algebra argument transfers the resulting identity to the stated family.

| Completed length | Normalized words | Representatives requiring certificates | Deletions checked |
|---:|---:|---:|---:|
| 19 | 1,714,217 | 101,822 | 1,934,618 |
| 24 | 115,459 | 5,764 | 138,336 |
| 29 | 147 | 3 | 87 |

At length 19 the verifier can also accept a direct partition into blocks of sizes 6, 6 and 7. It separately checks the rank-at-most-two case and the short zero-sum bound at length 33. The [coverage checker](davenport/cover/check.cpp) expands representatives and traverses normalized words independently of the [generator](davenport/enumeration/scan.cpp). The [integer checker](davenport/linear/verify.py) verifies every deletion. An [alternative Fourier construction](davenport/structural/README.md) uses the same classification.

From the repository root, using Python 3.10+ and Clang or GCC with C++17 and unsigned 128-bit integers, run

```sh
cd davenport
python3 replay.py
```

For byte-for-byte regeneration of the representative lists, the alternative certificates and the [five auxiliary Lean files](davenport/formal/), use Lean 4.36.0 with `Init` and run the following from `davenport/`.

```sh
python3 replay.py --regenerate --alternate --lean lean
```

The verified [file manifest](davenport/SHA256SUMS) and [reference log](davenport/verification.log) are included. The SHA-256 digest of the release asset `Davenport-C5-proof.zip` is

```text
8e6f0f49c4445a2ce7eb614f084e785fb89a19165df4d68aa07b7adf580793ca
```

GitHub's automatically generated source archives have different contents and hashes. The standalone HTML file uses MathML and can be opened offline. AI tools assisted with the mathematical arguments, code, tests and exposition. Independent scrutiny is welcome, especially of the normalization and pruning in the finite search.

## 中文说明

本仓库由 **@wanli1145** 发布首版研究草稿，暂不列论文作者。全文、源码、整数证书、替代构造和五份 Lean 辅助文件均收录在首版中。本文提出秩三 Davenport 常数一个混合素数族的计算机辅助证明，保留三个不同指数。论文尚未经过期刊同行评审，整体上界尚未在 Lean 中形式化。请从[正文第 4、5 节](davenport/证明稿.md)和[重放说明](davenport/README.md)开始复核。
