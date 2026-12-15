# The first rank-two layer in characteristic five

Research supplement, 15 December 2026. This is an AI-assisted computer-aided argument. It uses the notation and the rank-two input of *Finite differences and Davenport constants in rank three*. It requires independent review. This supplement makes no claim of precedence or of formal verification.

## Statement

**Proposition.** In characteristic five, $C_a\oplus C_b$ has $P_{\le4}$ whenever $5\mid a\mid b$.

**Consequence.** Let $h\ge1$, $q=5^h$ and $5\mid a\mid b$. For $G=C_q\oplus C_{qa}\oplus C_{qb}$ one has
$$
D(G)=q(1+a+b)-2,\qquad \nu_5(G)=\nu(G)=D(G)-2.
$$
Indeed the rank-three induction uses $K=4$ and $T_3(5)=32=(4+4)(5-1)$, with the value of $T_3(5)$ taken from the same [Gao–Hou–Schmid–Thangadurai input](https://doi.org/10.5281/zenodo.8281159) as the manuscript. The additional range includes $a=10,\ b=30$ for every $h$. This example has $D=41\cdot5^h-2$ and is not a primary group. This result extends the characteristic-five range of Theorem 1.1, and leaves other primes with a single factor of $p$ in $a$ unresolved by this argument.

## 1. Reduction to a problem over the plane

Put $M=C_a\oplus C_b$, $N=5M$, and $E=M/N=\mathbb F_5^2$. For a zero-sum-free sequence $S$ let $A(S)$ consist of all elements which may be appended while preserving that property. In the notation of the manuscript the property $P_k(M)$ asks for a function of difference degree at most $k$ with value one at zero and zero on $A(S)$, whenever $|S|=d^*(M)-k$.

Corollary 3.3 supplies $P_0,P_1$. Fix $2\le k\le4$. Remove disjoint nonempty blocks of length at most five summing into $N$ until none remain. Let $j$ be the number removed, $5j-z$ their combined length, and $t$ the number of remaining positions. The sequence $C$ of sums of the removed blocks is zero-sum-free on $N$. By the rank-two formula $l=d^*(N)-j\ge0$. Lemma 3.2 and the length count give
$$
t\le12,\qquad 5l+8+z=k+t .
$$
Thus $l=0$ or $1$. For $l=0$, the proof of Proposition 2.4 applies directly with $P_0(N)$. For $l=1$ keep any
$$
L=13-k\in\{11,10,9\}
$$
of the $t=L+z$ remaining terms, writing these as $r_i$ and their colours in $E$ as $v_i$. Ignoring the other terms only weakens the necessary constraints. There is no nonempty zero sum of at most five of the $v_i$. Since $L\ge9=D(E)$ there is a nonempty zero sum of some length in $E$.

Now $|C|=d^*(N)-1=D(N)-2$ and $N$ is nontrivial. The sum of any nonempty zero-colour subset of the retained terms belongs to $A(C)$ by disjointness. Consequently $A(C)$ is nonempty. Lemma 3.1 of the manuscript gives a homomorphism on $N$ with a common nonzero value $c$ on $A(C)$. Place its cyclic target in $\mathbb Q/\mathbb Z$ and extend the map to $\psi:M\to\mathbb Q/\mathbb Z$. For completeness, when adding a generator $u$ to a subgroup on which the map is defined, let $d$ be the order of $u$ modulo that subgroup. Assign to $u$ any $d$-th root, in additive notation, of the prescribed value of $du$. This preserves all relations and is possible by divisibility. Repeat until the whole group has been included.

Set $w_i=\psi(r_i)$, and for a position set $J$ put $v(J)=\sum_{i\in J}v_i$ and $w(J)=\sum_{i\in J}w_i$. Write $B=-\overline{A(S)}\subseteq E$ for the negatives of the projected completions. We have the following necessary conditions.

1. Every nonempty $J$ with $v(J)=0$ satisfies $w(J)=c\ne0$.
2. For each $g\in B$, the value $w(J)$ is the same for all $J$ with $v(J)=g$. Indeed fix $x\in A(S)$ with $-\bar x=g$. Every such $J$ gives $x+\sum_{i\in J}r_i\in A(C)$, so $w(J)=c-\psi(x)$.
3. Zero does not belong to $B$, by comparing the empty set and a nonempty zero-colour subset. More generally, if $v(J)=g$ and some nonempty $Z$ disjoint from $J$ has $v(Z)=0$, then $g\notin B$. Compare $J$ and $J\cup Z$.

These facts apply simultaneously with the same $C,\psi,c$. No assumption about the characteristic of the target of $\psi$ is made.

## 2. Removing multiple occurrences from the tag equations

For each colour $u$ occurring with multiplicity $m_u$, a single tag $W_u\in\mathbb Q/\mathbb Z$ may be assigned for all occurrences, preserving every equation in conditions 1 and 2. To see this, consider all nonempty zero-colour subsets and all representations of the colours in $B$. If one uses strictly between zero and $m_u$ positions of colour $u$, swapping a selected and an unselected position shows equality of their tags. Every selected tag equals every unselected tag, hence all are equal. Otherwise these equations see either all or none of the occurrences of $u$, and one can divide their total tag by $m_u$ in $\mathbb Q/\mathbb Z$. This also explains why no division inside the original cyclic target is required.

For a multiplicity vector $v$ of integers, write $D(v)$ for the assertion $\sum_u v_u W_u=0$. The following implications use only addition and cancellation.

* A nonempty zero-colour subset has a vector on which $D$ is false. The difference of any two such vectors satisfies $D$.
* If $g\in B$, the difference of the vectors of any two representations of $g$ satisfies $D$.
* For any integer vectors $l,r,v$ with $l+r=v$, any two of $D(l),D(r),D(v)$ imply the third. Also $D(v)=D(-v)$.

The finite check uses a restricted collection of these implications. It does not require that every satisfying Boolean assignment be realizable by actual tags.

## 3. Separating polynomials

For every possible normalized sequence $(v_i)$, the computation below shows that any $B$ satisfying the preceding necessary constraints is contained in the zero set of a polynomial $P$ on $E$ of degree at most $k$ with $P(0)\ne0$. Taking
$$
 f_S(x)=P(-\bar x)/P(0)
$$
then proves $P_k(M)$, since translation differences lower polynomial degree and the projection is additive.

The following list is the entire library used in the calculation. All arithmetic in this list is in $\mathbb F_5$.

* For all $k$, products of at most $k$ affine factors $1-\alpha x-\beta y$ with $(\alpha,\beta)\ne(0,0)$.
* For $k=3$, also $x(x-1)(x-2)+(y-2)(y-3)(y-4)$ and the polynomial with $x,y$ exchanged.
* For $k=4$, also differences $u(x)-v(y)$ and their transposes where $u,v:\mathbb F_5\to\{0,1\}$ are arbitrary with $u(0)=1$ and $v(0)=0$. Each function has a univariate representative of degree at most four, by interpolation.
* For $k=4$, also
$$
 x(x-1)(x-2)(3x+2-y)+y^4-1
$$
and its transpose, and
$$
 (x-2)(x-3)(x-4)(4-y-2x)+(y-4)(y-2)(y-1)y .
$$

The values at the origin are respectively $1$, $1$, $1$, $-1$ and $4$ for the displayed families and polynomials. For each polynomial, the constraint encoding failure of that separator requires at least one included colour with nonzero polynomial value.

## 4. Exhaustion and encoding

Work in the [prime5](prime5/) directory. The file [cover.sql](prime5/cover.sql) is a declarative SQLite query emitting quantifier-free Boolean assertions in SMT-LIB. The command-line SQLite shell used here has generate_series. No external input table or mathematical solver callback is used.

An element $(x,y)$ with coordinates from 0 to 4 is coded by $x+5y$ and printed as the ASCII character of code $65+x+5y$. Choose a most frequent colour as $(1,0)$ and a most frequent colour outside its span as $(0,1)$. An outside colour exists, since five terms on a line through zero force a short zero sum. Apply the corresponding basis change. Keep these first two positions, labelled B and F, then list the rest in nondecreasing code order. Ties in multiplicity do not require a unique representative.

The recursive table R stores the sets of sums of exactly $1,2,3,4$ positions as 25-bit words. Its initial masks 34 and 64 represent the two chosen terms and their sum. A possible next term is rejected precisely when its negative belongs to one of these sets. Update by translation of the previous masks. The mask $1082401=1+2^5+2^{10}+2^{15}+2^{20}$ helps rotate each row, followed by a cyclic rotation of the five rows. The shorter query [roster.sql](prime5/roster.sql) recomputes this part by coordinate addition on each set bit. After the multiplicity conditions the numbers of words at lengths $11,10,9$ are $21,60,125$ respectively. These are counts of normalized inputs and need not be orbit counts.

Tables U and B enumerate all position masks and their colours. Tables Z and Y implement condition 3 of Section 1. F lists the remaining possible nonzero colours. Its Boolean variable $b_g$ represents $g\in B$ in the mathematical notation. The SQL table B of masks is distinct from this mathematical set.

For the tag constraints, c0 and c1 encode a multiplicity vector by $\sum_u v_u 32^{j(u)}$, with $j(u)$ the zero-based index of the first occurrence of $u$. Every exponent is at most ten. Each digit is at most four for an ordinary position subset. Table dif takes differences inside each relevant colour class, up to simultaneous sign. The zero difference is unnecessary. Table ds0 collects those differences and all nonempty zero-colour vectors. Table ds adds absolute differences of elements of ds0. The absolute value of the integer code simply chooses the sign of the whole vector. Table sums tests $l+r=v$ with $l$ in ds0 and $r,v$ in ds. Every digit of the vector $l+r-v$ has absolute value at most $4+8+8=20<32$, so equality of the integer codes implies vector equality by successive reduction modulo 32. No integer overflow occurs, since even $20\sum_{j=0}^{10}32^j<2^{63}$. The Boolean $d_v$ represents $D(v)$.

Tables lines0 through p2 enumerate unions of at most $k$ of the indicated lines on F. A line covering no new point can be omitted. The tables poly3, poly4 and special encode the remaining polynomials. The mask holes records nonzero polynomial values on F. The last clause for each mask is the disjunction of the corresponding $b_g$, empty disjunction false. Identical masks are merged. If one of the polynomials succeeds for all of F, then the instance is already contradictory.

The result is 206 independent queries, each in a fresh push/pop scope. There are 1,510,005 failure-of-separator clauses and 191,641 addition triples over all queries. All 206 results were unsatisfiable using Z3 4.15.0. This excludes failure of every separator in Section 3 for any actual $B$. Together with Sections 1 and 2 this proves the stated proposition, subject to the correctness of the encoding and computation.

## 5. Reproduction

The compressed formula [cover.smt2.gz](prime5/cover.smt2.gz) expands to 107,002,201 bytes. From the prime5 directory, the following commands use SQLite 3.43.2 and Z3 4.15.0. The independent roster need only match the words, not the constraint ordering. The emitted assertion order is fixed for the tested SQLite version.

    sqlite3 -safe :memory: < roster.sql > roster-new.out
    cmp roster-new.out roster.out
    sqlite3 -safe :memory: < cover.sql > rebuilt.smt2
    gzip -dc cover.smt2.gz | cmp - rebuilt.smt2
    z3 rebuilt.smt2 > rebuilt.out
    cmp rebuilt.out cover.out
    grep -v '^unsat$' rebuilt.out | cmp - roster.out
    grep -xc unsat rebuilt.out

The last count should be 206. A difference in assertion ordering with another SQLite version would require inspection of the generated instances. See [SHA256SUMS](prime5/SHA256SUMS) for the recorded hashes, including the expanded file named cover.smt2. The use of a second roster query checks the coordinate translation stage. It does not constitute an independent proof of the entire encoding. No Lean certificate of this result is claimed.

### Separate SAT backend

[disjunction.sql](prime5/disjunction.sql) translates the same mathematical relations directly to DIMACS without passing through Z3. Each of the 206 cases has an additional selector. The first clause requires at least one selector to hold. In every other clause the negation of the applicable selector is added. Thus the formula is satisfiable exactly when at least one of the 206 counterexample queries is satisfiable. The resulting file has 24,937 variables and 2,112,158 clauses.

    sqlite3 -safe :memory: < disjunction.sql > disjunction.cnf
    shasum -a 256 -c SHA256-CNF
    cadical --check --checkproof=2 --lrat -t 140 disjunction.cnf

The stored hash of the 94,765,530-byte DIMACS instance is 76b6852f522ebdc48efbd0ea5b41954522e34299c8f831d32fccfd1022e359aa. The [CaDiCaL 2.1.2 log](prime5/disjunction.log) records UNSATISFIABLE, 1,786 internal LRAT checks and exit 20. The two solvers use different Boolean encodings. The rank-two reduction and the relational construction of the cases, differences and polynomial masks are shared. No separately certified LRAT proof or independent verification of those common inputs is claimed.
