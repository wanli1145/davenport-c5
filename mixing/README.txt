Mixing selections in a rank-three Davenport problem
Unsigned, AI-assisted research draft, 16 December 2026

Read paper/main.pdf. The proof assumes a common parity representation
and a linear total height bound. Theorem 1.1 also assumes control of
the frozen subset sums. Section 8 instead derives necessary conditions
for failure of finite reduction. The extremizers in these two parts
are different. Neither proof establishes the upper bound for the prime
family or for arbitrary rank three. Independent mathematical review
and a systematic priority check are pending.

The local draft cited as [1] supplies motivation only and is omitted
from this distribution. This manuscript takes its own height bound
as a hypothesis.

From the extracted directory use Python 3.11+ with assertions enabled,
Lean 4.36.0 with Std and optionally Tectonic.

  shasum -a 256 -c SHA256SUMS
  python3 -B tests/check.py
  lean local/Check.lean
  (cd paper && tectonic main.tex)

The seeded tests implement the two-selection mixing step with exact
rational arithmetic on five diagonal quotients. They also check an
interval boundary and the axis grid example. They do not enumerate
all possible lists. The Lean statement verifies the scaled interval
bound for the corrected count in Lemma 4.2. The construction of that
count, limiting arguments and group claims remain unformalized.
