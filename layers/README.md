# Finite differences and Davenport constants in rank three

**Research draft v3.0.0, 15 December 2026** · Deposited by [@wanli1145](https://github.com/wanli1145) · [GitHub Release](https://github.com/wanli1145/davenport-c5/releases/tag/v3.0.0)

[16-page manuscript](paper/main.pdf) · [LaTeX](paper/main.tex) · [Proof supplement at five](firstlayer.md) · [Reproduction instructions](prime5/README.md) · [File hashes](SHA256SUMS)

This unsigned draft studies infinite families within the rank-three Davenport problem. **The general conjecture remains open in this work.** Generative AI contributed substantially to the mathematics, computations and writing. Independent human verification and journal peer review are pending. The depositing account identifies the publisher of these files. No paper authors have been assigned.

## Proposed results

For a prime $p$, positive integers $h,a,b$ with $a\mid b$, and $q=p^h$, put $G=C_q\oplus C_{qa}\oplus C_{qb}$. The manuscript gives arguments for

$$
D(G)=q(1+a+b)-2,\qquad \nu_p(G)=\nu(G)=D(G)-2
$$

in the ranges below. The second assertion localizes the missing subset sums of long zero-sum-free sequences in a coset avoiding zero, of a subgroup of index $p$.

| Range | Where to look |
|---|---|
| $p^3\mid a$ for every prime | Theorem 1.1 and Section 6 |
| $p^2\mid a$ for $p\notin\{7,11\}$ | Theorem 1.1, including the bound $\eta(C_{13}^3)\le205$ in Proposition 5.1 |
| $p^2\mid a$ at 7 and 11 | Corollary 6.1, using [Peng and Wu, Theorem 1](https://zenodo.org/records/25113585/files/egz_zp3_exact.pdf). Their computations have not been repeated here. |
| $p=5$ and $5\mid a$ | Theorem 1.3(1), using the check in Section 7 and [Gao et al., Theorem 1.7](https://doi.org/10.5281/zenodo.8281159) |
| $a=b=up$ with fixed $u$ and all sufficiently large primes $p$ | Theorem 1.3(2), using [Gao, Geroldinger, Wang and Zeng, Section 5](https://arxiv.org/pdf/2611.24775v5#page=19). The threshold is independent of $h$ and is not explicit. |

The paper uses a common transfer argument in Proposition 2.4. Several subfamilies were known previously. Section 1 discusses overlap, and Proposition 6.4 compares one specific subgroup bound. No general priority or optimality claim is made.

## Review and reproducibility

The pre-release review combined separate AI readings with the checks below. It focused on the rank-two inverse theorem and its edge cases, the transfer through arbitrarily many layers, the two applications of matroid union at thirteen, the reduction to a plane at five and the use of the correction function in the flag argument. The manuscript states the selection threshold in Lemma 5.3 explicitly. Readers checking the classification can compare [Zhong, Theorems 2.4 and 2.5](https://doi.org/10.1007/s00493-025-00153-3) and the earlier [Grynkiewicz addendum](https://arxiv.org/abs/2107.10619).

From this directory run `shasum -a 256 -c SHA256SUMS` before generating any new files. The manuscript is self-contained as a LaTeX source with an embedded bibliography. To rebuild it, run `tectonic main.tex` in the paper directory.

- **Section 7.** The independent roster and regenerated 107,002,201-byte SMT file matched the archive. Z3 returned unsatisfiable on all 206 normalized inputs. CaDiCaL returned unsatisfiable on both DIMACS encodings with 2,112,158 clauses apiece. The two encodings share parts of the construction. Internal LRAT checking did not furnish an independently replayed proof certificate. See the [detailed protocol](prime5/README.md).
- **Corollary 6.2.** The [companion paper](companion/main.pdf), [source](companion/main.tex) and [companion distribution](companion/Davenport-doubling.zip) supply this separate input. Extract the archive into an empty directory. Its README points to the nested historical enumeration package. The older files were checked by hashes and the earlier enumeration was not rerun for this release.
- **Second doubling.** The [additional argument](auxiliary/verify/reduction.md) and [checks](auxiliary/verify/README.md) are separate from the main paper. The partition and roster queries, split-certificate checks and both Z3 responses were reproduced for this release. This supplement uses the companion paper.

### Scope of formal verification

The [Lean files](checks/lean/) use Lean 4.36.0. Each directory contains the question, proof sources, a MathResearch 2.2 proof bundle and a replay record. Keep the question with the bundle to preserve its scope. The following statuses were reproduced from a clean extraction, with byte-for-byte agreement on the replay records.

| Directory | Strict replay | Scope |
|---|---|---|
| [recurrence](checks/lean/recurrence/) | exit 0 | Arithmetic and induction for an abstract transfer predicate |
| [packing](checks/lean/packing/) | exit 0 | Numerical inequalities in Lemma 5.3, assuming geometric and rank bounds |
| [original](checks/lean/original/) | exit 1 | Only the lower bound and a logical implication are certified. The full upper bound is missing. |

For MathResearch 2.2 users, run the command below from each directory, with SKILL set to the installed skill directory and CONFIG to the local configuration file with Std imports.

    python3 "$SKILL/scripts/research.py" replay proofs.json --problem problem.json --config "$CONFIG" --require-goal

The main group-theoretic results and the translation of Section 7 into formulas have not been verified in Lean.

## 中文说明

这是未投稿、未经同行评审的研究草稿，仅标注发布账号 @wanli1145，暂不列论文作者。正文研究秩三 Davenport 猜想的若干无限子族。第 7 节依赖计算机辅助证明，第 8 节使用已有旗标定理。生成式 AI 深度参与数学推导、计算与写作。Lean 只核验了局部命题，一般猜想仍未解决。
