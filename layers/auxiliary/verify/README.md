# Finite supplement for even ratios at the second doubling

Read [the reduction](reduction.md) first. Its companion manuscript and earlier finite inputs are in Davenport-doubling.zip in the distribution. The two assertions verified here apply only to Section 5 of the reduction. No enumerative assertion from this directory is used for the prime-power transfer in the new manuscript.

## Scope of the enumeration

Positions, including equal terms, are distinguished. Fix the three-bit edge order 01, 02, 03, 23, 13, 12. The group of the middle layer is represented by a five-bit word $u+8c$, $u\in E$, $c\in F$. The sum has low part $u\oplus v$ and high part $c\oplus c'\oplus\lambda(u\mathbin{\&}v)$. The images of the three bits $1,2,4$ under $\lambda$ are respectively $(0,1,2),(1,1,2),(1,2,0)$ when $d=1,3,4$. The negative of a word is three times the word. An arbitrary shift of the chosen lifts of a basis of $E$ by $F$ gives an automorphism fixing both the kernel and the quotient pointwise. Thus we can normalize the high tags at the independent colours $3,4,5$ to zero. A basis change $M$ preserving the kernel point induces a map $N$ on $F$ satisfying $N\lambda=\lambda M$. Mapping the lifts to lifts of the new basis and mapping $F$ by $N$ preserves all the defining relations. These operations are on the finite quotients. The lifting and choice of halves in the final quotient are justified in the reduction.

The constraints named one use another necessary condition. Fix one term $Z=L_i$ or $X_{e^*}$ of a triple in (2). The same sequence $BZ$ has length $h-2$ for every such triple. By the companion theorem on $\nu_2(H)$ one linear form on $E$ takes value 1 on each partner. The sum of the two partners, $T_B-Z$, maps to zero. Since the form only sees $E$, addition and subtraction of $Z$ are equivalent here. These are the four variables f and six variables g. No uniqueness or common choice between different fixed terms is assumed.

The six edge colours $a_e$ from (1) automatically obey the four triangle relations at vertices by $\sum W=\sum L$. They are distinct and nonzero. Their missing colour is $p=a_0\oplus a_3$ in the notation of the supplement. The edge order restrictions are achievable by relabelling vertices as described there. For $d=1$ the shears fixing 1 and 2 send $4$ to $4+k$ in $E$, $k=0,1,2,3$. They send any missing colour outside the span of 1 and 2 to 5. For $p=1$ or $2$, after edge ordering the low edge tuples are respectively
$$
 (2,4,6,3,5,7),\qquad(1,4,5,3,6,7).
$$
The shear with $k=p$ restores the ordered tuple after interchanging vertices $(01)(23)$, that with $k=3$ after $(01)$, and the remaining nonidentity shear after $(23)$. Choose a lexicographic minimum of the low parts of $(L_0,L_1,L_2,X_0,X_1,X_2)$ among these four relabellings. These are exactly the last six inequalities in extra.smt2. Any new high tags are normalized again, and the omitted colour and total value are transformed along with them. No minimization on high tags is required. Multiple representatives would cause no problem.

## Roster coverage

Run the commands from this directory using Z3 4.15.0, the SQLite command-line shell with JSON, readfile and generate_series (tested with 3.43.2), and optionally CaDiCaL 2.1.2.

    sqlite3 :memory: < partitions.sql
    sqlite3 :memory: < roster-check.sql
    z3 roster.smt2 | sort | uniq -c
    z3 extra.smt2

The first output is 11|81|11|81. The query reconstructs the unordered three-block partitions on the eight positions using masks $m<n<255-m-n$ with disjoint bits and zero projected sum in every block. All 11 disjuncts, with a total of 81 tests across the 11 input types, match the expressions in sorted. Each triple is tested in every order by tri.

The second output is 64|64|0|64|64. It checks all word assignments reconstructed directly from roster.json against the 64 exclusions and the 64 separate membership queries. The array val lists the high tags in order L, X, W. Fields i and j are the tags at colours 6 and 7. All entries have $d=1$. The old roster is used as a proposed list. The assertion that it is exhaustive comes from extra.smt2, which excludes all 64 rows while leaving the auxiliary linear forms free. The expected solver outputs are 64 copies of sat and one unsat, respectively. Removing the roster clauses, push, pop, check-sat and empty lines gives the same constraint text in the two files.

For a second SAT backend, the DIMACS instance extra.cnf has 32955 variables and 266400 clauses. The conversion used the Z3 Python bindings with the same library version.

    python3 -B -c 'import z3; g=z3.Goal(); g.add(*z3.parse_smt2_file("extra.smt2")); sub=z3.Then("simplify","solve-eqs","bit-blast","tseitin-cnf")(g); assert len(sub)==1 and sub[0].precision()==0; print(sub[0].dimacs())' > regenerated.cnf
    cadical --check --checkproof=2 --lrat extra.cnf

The expected CaDiCaL exit status is 20 for UNSAT. The included log records internal LRAT checking. This is a second solver on a Z3 translation. Neither that translation nor the mathematical encoding was checked by a proof assistant. No external LRAT proof file is claimed.

## Split certificates

    sqlite3 :memory: -cmd 'CREATE TABLE cert(id INTEGER,r INTEGER,w INTEGER,p INTEGER)' -cmd '.import --csv witness.csv cert' < inspect.sql

The output should be

    certificates|14336|14336|0|0
    block checks|14336|0|0|0

The columns in witness.csv are one-based row id, colour $r$, split word $w$ and a packed integer
$$
 2^{26}e+2^{14}A+4B+c_2 .
$$
Here $e=0,1,2$ selects an opposite pair, $A,B$ are 12-bit position masks and $c_2$ is the tag of the second block. Each row uses one $r$, chosen as two plus the length of the old acceptedSplits list. Its contents carry no proof weight. The 224 possible external first terms are all $w$ with $0\le w<256$ and at least one of bits 1, 4 or 32 set as bit masks. This includes equal halves. The checks require 14336 distinct valid pairs of row and first term, disjoint masks, nonempty first block, matching split position, and three actual coordinate sums in $4P$ violating the fixed rule. The checker recomputes every sum in each cyclic coordinate from the JSON and the masks. The following separate search uses packed subset sums and a minimum over valid witness codes.

    sqlite3 -safe -csv :memory: < witness.sql > regenerated.csv
    cmp regenerated.csv witness.csv

An initial working query used two aliases differing only by case. SQLite treated them as one identifier. The released checker uses the distinct name secondres and the displayed counts are from the corrected query. All source files, solver outputs, the CNF and witnesses are included. These finite checks do not verify the original unrestricted rank-three conjecture.
