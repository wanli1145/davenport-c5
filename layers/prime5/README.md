# Computations for Proposition 7.1

The [mathematical supplement](../firstlayer.md) describes the reduction and the precise polynomial list. These checks establish a finite implication, conditional on the translation into formulas. They do not enumerate the original abelian groups. Use a separate working copy of this directory. The SQLite shell must supply generate_series. Reference versions are SQLite 3.43.2, Z3 4.15.0 and CaDiCaL 2.1.2.

## Individual Boolean instances

    sqlite3 -safe :memory: < roster.sql > rebuilt-roster.out
    cmp rebuilt-roster.out roster.out
    sqlite3 -safe :memory: < cover.sql > cover.smt2
    gzip -dc cover.smt2.gz | cmp - cover.smt2
    shasum -a 256 -c SHA256SUMS
    z3 cover.smt2 > rebuilt.out
    cmp rebuilt.out cover.out
    grep -v '^unsat$' rebuilt.out | cmp - roster.out
    grep -xc unsat rebuilt.out

Expect 206. The alternate roster uses coordinate addition in place of bit rotations. Words are printed before the corresponding answer. All 206 have nonempty F. Products of lines meeting none of F contribute only redundant failure clauses.

## Two DIMACS files

    sqlite3 -safe :memory: < disjunction.sql > disjunction.cnf
    shasum -a 256 -c SHA256-CNF
    cadical --check --checkproof=2 --lrat -t 240 disjunction.cnf
    echo $?
    sqlite3 -safe :memory: < cnf.sql > check5.cnf
    shasum -a 256 -c SHA256-ALT
    cadical --check --checkproof=2 --lrat -t 240 check5.cnf
    echo $?

Each run should print UNSATISFIABLE and exit 20. Run these commands individually if the shell stops at nonzero exits. Hashes cover the generated inputs and where indicated the saved logs. New logs may have different timings. Different SQLite versions can change the order of clauses, which calls for inspecting any hash mismatch.

| Input | DIMACS header | Bytes | Internal checks |
|---|---|---:|---:|
| disjunction.cnf | p cnf 24937 2112158 | 94,765,530 | 1,786 |
| check5.cnf | p cnf 26336 2112158 | 82,653,280 | 1,529 |

The second file uses the slower coordinate recurrence from roster.sql. It enumerates positive masks directly and sums the coordinates at the indicated positions. The empty mask is unnecessary since zero is separately excluded from F. It uses 25 in place of 32 in the vector code. The digit bound 20 is strictly smaller than both radices. When numbering from 1, variable i selects input i. Colour n of input i uses 206+24(i−1)+n. This reserves numbers up to 5150, some unused. Vector variables start at 5151. Both encodings add a single clause requiring a selector and guard all other clauses by negating their selector. Any satisfying assignment would therefore yield at least one satisfying case.

The two encodings share the mathematical reduction, the logic of the colour exclusions, parts of the SQL defining vector implications and the polynomial masks. Internal LRAT checks provide no independently replayed proof file. These results have not been verified in Lean.
