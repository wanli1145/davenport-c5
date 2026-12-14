# Integral zero-sum identities in rank three and periodicity of incidence thresholds

[Read the English research draft](main.pdf) · [LaTeX source](main.tex) · [Published data, v1.0.0](https://github.com/wanli1145/davenport-c5/releases/tag/v1.0.0)

The PDF and source are self-contained as an article. The computer-assisted proof in Section 4 also uses the adjacent `davenport/` data directory. The v1.0.0 files are unchanged. The depositing account is [@wanli1145](https://github.com/wanli1145). No paper authors have been assigned. The draft was developed with substantial generative AI assistance and has not undergone journal peer review.

## What to check first

- Section 2 proves eventual periodicity for arbitrary finite abelian groups over fields without using code. The slope is the part of the exponent prime to the characteristic, or the whole exponent in characteristic zero. The period given for the correction may be nonminimal.
- Sections 3–5 give a sharp weighted result. On $C_5^3$ at length $5t+13$, the largest minimum integral weight norm is $2^{t+2}-1$ for $t\ge 1$. The upper bound uses exhaustive computation. At every modulus $m\ge 2$, one explicit sequence attains this norm. A universal upper bound for larger moduli remains open here.
- Section 6 gives the mixed-group application and exact threshold values on a progression. In characteristic $p$, the progression for $C_{5p^a}\oplus C_{5p^b}\oplus C_{5p^c}$ with $p\ne 5$ and $a\le b\le c$ consists of the multiples of $p^a$. The degree-zero case gives the Davenport constant. Theorem 6.4 determines all degrees for cyclic groups of order $2m$ with odd $m>1$ in characteristic two. The correction has least period two.
- Section 7 gives a character construction, including examples at odd composite moduli. In the finite calculation this construction reuses the representative lists and checks their identities in a different way. It does not supply a second proof of completeness. Proposition 7.2 also gives a direct construction with repeated directions in arbitrary finite abelian groups.

## Offline verification

Use Python 3.10 or later and a C++17 compiler supporting `unsigned __int128` such as Clang or GCC. Set `CXX` if the compiler is not named `c++`. No external Python packages or network access are needed. From the top level containing both `paper/` and `davenport/`, run one of the following.

```sh
python3 paper/verify.py --examples-only
python3 paper/verify.py
python3 paper/verify.py --full
python3 paper/verify.py --full --lean lean
```

1. The first command runs five supplementary tests. They check 24 explicit extremal witnesses and their layer masses, 146,146 modular comparisons in the compression calculation, and 684 signed moment sums in the examples at moduli 7, 9 and 13. The fibre test includes all 46,656 choices of two extra terms for the specified four directions modulo 6. Binary elimination checks all 183,970 multisets at the predicted thresholds for the cyclic groups of order 6 in degrees 0–3 and order 10 in degree 1, plus a lower witness in each case. These are checks of particular cases of the written arguments.
2. The default also checks the pinned SHA-256 manifest and its 38 entries, compiles the finite checker, runs the unrestricted length-33 branch and the three coverage checks, and verifies 107,589 integer certificates across 2,073,041 deletions.
3. The full run also regenerates the three lists byte for byte and checks the alternate character construction.
4. The last command adds five local Lean 4.36.0 checks. Supply an absolute path in place of `lean` if needed. These cover selected auxiliary results only. No end-to-end Lean proof of the main theorems is claimed.

The verifier accepts `--data PATH` for a separate copy of the `davenport/` directory from the [pinned commit](https://github.com/wanli1145/davenport-c5/tree/70b11b36deb29a682a96880be9a908b31aead8b1). The expected SHA-256 of its `SHA256SUMS` is `ddb9a9a89aaed327f676162aa39733154414547defa5134350340f76afa67fa2`. A successful run still depends on the mathematical reduction and the correctness of the programs and their environment.

## Typesetting

The bibliography is embedded in `main.tex`. Compile it with Tectonic or run pdfLaTeX twice and repeat if cross-references require another pass. The standalone source archive contains only this file. The reproducibility archive includes both directories, with a transcript of the full verification for comparison.
