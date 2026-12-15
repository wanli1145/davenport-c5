# Missing sums at first invariant factor four

Mathematical supplement to *Davenport constants in rank three and missing sums in doubled groups* (the companion paper, 15 December 2026). Numbered results from that paper refer to the version with Theorems 1.1 and 1.2. The five-colour case uses two finite assertions specified below. Their verification and the additional finite inputs used by the final corollary are separate parts of the argument. This is a research draft with substantial AI assistance.

## Statement and notation

**Theorem.** Let $2\mid a\mid b$ be positive integers. For $G=C_4\oplus C_{4a}\oplus C_{4b}$ one has
$$
\nu_2(G)=\nu(G)=D(G)-2=4(a+b).
$$

**Corollary.** For $n\in\{12,16,20\}$ and the same $2\mid a\mid b$ one has
$$
D(C_n\oplus C_{na}\oplus C_{nb})=n(1+a+b)-2 .
$$

Write $\sigma(S)$ for the sum of a sequence and $\Sigma(S)$ for all its subsequence sums including zero from the empty choice. Equal entries at distinct positions can be selected separately. In an ambient group $M$, write $A(S)=M\setminus(-\Sigma(S))$. For a zero-sum-free sequence these are precisely the elements that can be appended while preserving that property. An atom is a nonempty zero sum with no nonempty proper zero sum. A partition of an atom into nonempty blocks of sums in a subgroup produces an atom of block sums in that subgroup, since a proper subcollection lifts to a proper subsequence. In particular the number of blocks is at most the Davenport constant of the subgroup.

Put
$$
 H=2G,\quad K=4G,\quad k=D(K)=a+b-1,\quad h=D(H)=2k+2,\quad D(G)=2h+2=4k+6 .
$$
These formulas follow from rank two and the cases $m=2,4$ of Theorem 1.1. By Theorem 1.2 and Corollary 2.5 of the companion paper, $\nu_2(H)=h-2$ and $\nu_2(K)=k-2$. Thus in either group a zero-sum-free sequence of length two below its Davenport constant has all its possible completions mapped to $1$ by **one** homomorphism to $C_2$, independent of the completion. We use the successive quotients
$$
 Q=G/H,\qquad E=H/K,\qquad F=K/2K .
$$
The first two are $\mathbb F_2^3$ and identified by doubling. The third is $\mathbb F_2^2$. Doubling again induces a surjection $\lambda:E\to F$ with kernel $\{0,d\}$. A colour means the image in the indicated elementary quotient.

It suffices to construct such a homomorphism on $G$ for every zero-sum-free $T$ of length $D(G)-2$. At length $D(G)-1$ there are no completions. The reverse bound for ordinary $\nu$ follows by taking the standard generators with multiplicities one below their orders and deleting one copy of each of the first two generators. At this length $D(G)-3$ the three missing sums $-e_1,-e_2,-e_1-e_2$ cannot belong to a common coset avoiding zero. We have $\nu\le\nu_2$.

## 1. The two projections

A useful parity observation applies to both pairs $(G,H)$ and $(H,K)$. Write $(M,N)$ for such a pair, $l=D(N)$. An atom of length $2l+2$ over $M$ contains no term of colour zero modulo $N$, and its colours of odd multiplicity form an affine plane of four points avoiding zero.

Indeed, remove $z$ zero-colour singletons and pair equal nonzero colours as far as possible. The $s$ distinct remaining colours sum to zero, so $s=0,3,4,7$ by taking complements in the seven nonzero points. The singletons and pairs give $l+1+(z-s)/2$ blocks. Counting the remaining triple or quadruple as one further block, or the seven as a triple and a quadruple, leaves only $(s,z)=(4,0)$ or $(7,1)$. In the latter case fix the $l-2$ singleton and pair sums. Every three-point line (a nonzero triple summing to zero) and its complement complete the fixed sums to an atom in $N$. Each line sum and complementary sum maps to 1 by the same homomorphism on $N$. The seven lines cover each position three times, so summing in $M$ before applying the map gives $7=3\cdot2$ in $C_2$, impossible. In the remaining case the four colours are the complement of a line.

Assume $A(T)$ is nonempty, as otherwise any surjection works. For $x\in A(T)$ put $y=-\sigma(T)-x$. Then $Txy$ is an atom and $y\in A(T)$, by considering either a proper zero sum or its complement. Pair the equal $Q$-colours of $T$ maximally **once**, keeping the same pairing for all $x$. Write $B$ for the pair sums in $H$, $S$ for the residual positions with distinct colours and $p$ for their colour sum. By parity, $|S|=2,4,6$ and $\bar x+\bar y=p$. For $p\ne0$ the possible colours are unions of pairs $\{q,q+p\}$ avoiding zero. If at most two pairs occur, their images in $Q/\langle p\rangle$ are at most two nonzero points, admitting a linear form with common value 1.

When $|S|=2$ both additional colours must lie outside the linear span of the two original colours to give the required plane. Quotienting by that span suffices. For $|S|=4$ fix a homomorphism $\phi:H\to C_2$ taking value 1 on all completions of $B$, which has length $h-2$. Any proper nonempty zero-colour block in $Sxy$ together with its complement gives such completions.

* If $p=0$, the four colours span $Q$. Take $J\subset S$ of colour sum $\bar x$. Then $\phi(2x)=\phi(x+\sigma(J))+\phi(x+\sigma(S\setminus J))-\phi(\sigma(S))=1$, so $u\mapsto\phi(2u)$ works.
* If $p\ne0$, the three missing colours are independent, so their sum $p$ is in $S$. The other three colours of $S$ form a line. Exactly one completion colour is in $S$, necessarily on this line. Write $s_q$ for its original term, $x$ for the completion of that colour and $L$ for the line sum. Then $\phi(2s_q)=\phi(L)+\phi(x+s_q)-\phi(x+L-s_q)=1$. All three choices would imply $2\phi(L)=3$, a contradiction. At most two completion pairs remain.

## 2. Six colours and fifteen triples

Assume $|S|=6$ and all three completion pairs occur. The missing point is $p$. The four lines avoiding $p$ meet at the six colours. Number the lines $0,1,2,3$, label intersections by edges, and use the edge order
$$
 01,\ 02,\ 03,\ 23,\ 13,\ 12 .
$$
Opposite edges $e,e^*$ differ by three in this list. Their colours sum to $p$, since the other four points are the symmetric difference of two lines. Write $s_e$ for the original term and choose one completing pair $x_e,x_{e^*}$ for each opposite pair, with $\bar x_e=\bar s_e$. Set in $H$
$$
 T_B=-\sigma(B),\quad L_i=\sum_{e\ni i}s_e,\quad
 W_e=W_{e^*}=\sum_{f\ne e,e^*}s_f,\quad X_e=s_e+x_e .
$$
Counting each $W$ once gives
$$
 W_{ij}=L_i+L_j-2s_{ij},\qquad \sum W=\sum L,\qquad
 X_e+X_{e^*}+W_e=T_B. \tag{1}
$$
Here $|B|=h-3=2k-1$. Call a triple in $H$ admissible when appending it to $B$ gives an atom of length $h$. We use the fifteen admissible triples
$$
 (X_e,X_{e^*},W_e)\quad(e=01,02,03),\qquad
 (L_i,X_e,T_B-L_i-X_e)\quad(i\notin e). \tag{2}
$$
The first three partition the eight remaining positions of $T x_e x_{e^*}$ into two pairs and a quadruple. In each of the other twelve the line and the pair are disjoint, leaving three positions of colour sum zero. These triples need not arise from the same original atom, but the sequence $B$ is identical throughout.

By the parity observation over $H$, all terms of $B$ and every admissible triple have nonzero $E$-colour. Pair $B$ maximally within colours, again independently of the triple. Write $C$ for the sums in $K$ and $R$ for the unpaired terms in $H$. Then
$$
2|C|+|R|=2k-1,\qquad |R|\in\{1,3,5,7\}.
$$
Each term of $C$ represents four original positions. For every admissible triple, flipping its three colours one by one in the colour set of $R$ leaves an affine plane avoiding zero.

## 3. One, three or seven residual colours

**One or three.** Remove the original positions represented by $C$ from $T$, leaving $T_0$. If $J$ is any proper nonempty subset of $T_0xy$ with sum in $K$, then $\sigma(J)\in A(C)$. Otherwise $J$ with certain fixed blocks would be a proper zero sum of $Txy$.

For $|R|=1$, $|C|=k-1$, so $A(C)$ is empty. Work modulo $K$ in $P=C_4^3$. For $|R|=3$, $|C|=k-2$. Choose one surjection $\eta:K\to C_2$ taking value 1 on $A(C)$, arbitrary if that set is empty. Work in $P=G/\ker\eta$. Here $|4P|=2$ and $P/4P=C_4^3$, so $P=C_4^2\oplus C_8$ up to isomorphism. No extension of $\eta$ to $G$ is needed.

In both cases the image of $T_0xy$ has no proper nonempty zero sum. Its length $4k+6-4|C|$ is respectively 10 or 14, exactly $D(P)$ by the primary group formula. Thus it is an atom over $P$, and the image of $T_0$ has length $D(P)-2$ and admits the image of every $x\in A(T)$ as a completion. Pull back the common linear form supplied by [Geroldinger–Yang, Theorem 3.5](https://arxiv.org/pdf/2608.19090#page=5) for the 2-group $P$.

**Seven.** Here $|C|=k-4$. An admissible triple $(x,y,z)$ must have three distinct colours $i,j,l$ forming a line, by the flipping rule. Let $r_u$ be the term of $R$ of colour $u$. Fix $C,y+r_j,z+r_l$, a sequence of length $k-2$ over $K$. This leaves the four terms $A$ off the line and the pair $x,r_i$. All proper nonempty zero-colour blocks among these six terms have sums mapping to 1 by one homomorphism $\phi:K\to C_2$. Taking $J\subset A$ of colour sum $i$ gives
$$
 \phi(2r_i)=\phi(r_i+\sigma(J))+\phi(r_i+\sigma(A\setminus J))
                 -\phi(\sigma(A))=1 .
$$
Thus $i\ne d$, and the same holds for $j,l$. Every admissible triple maps under $\lambda$ to the three distinct nonzero points of $F$.

For clarity, this last conclusion already contradicts (1)–(2). In $F$, all $X_e,X_{e^*},W_e$ are distinct, and each $L_i$ differs from every $X_e$ with $i\notin e$. For $e=ij$, neither $L_i$ nor $L_j$ equals $X_{e^*}$. Consequently $L_i,L_j,W_e,X_e$ lie in the two-point complement of $X_{e^*}$ among the three nonzero points. A linear form taking value 1 on that pair gives value 1 on $L_i+L_j-W_e$, the image of $2s_e$. The six edge colours therefore avoid $d$, forcing $p=d$. It follows that $\sum L=\sum W=\lambda(p)=0$ in $F$, so the three $W$ are distinct and the four $L$ have even multiplicities. Moreover all $L_i$ are equal: for any edge $e=ij$, the opposite-edge term $X_{e^*}$ excludes one value at $i,j$ and $X_e$ excludes a different value at the other two vertices. If two distinct $L$ values each occurred twice, a crossing pair of opposite edges would force **both** $X_e,X_{e^*}$ to equal the third value. If the common $L$ is $A_0$, all six $X$ avoid $A_0$, so each $W_e$ must equal $A_0$, again impossible.

## 4. Five residual colours and a uniform forbidden repetition

Now $|C|=k-3$. Write $V=-\sigma(C)\bmod 2K$. For **every** triple completing this fixed $C$ to an atom over $K$ of length $k$, the three images in $F$ satisfy the following rule.

* If $V=0$ they are distinct and nonzero. Set $O=0$.
* If $V\ne0$ they are a permutation of $(V,t,t)$ with $t\ne0$. There is a common $O\in F\setminus\{0\}$ for which $t=O$ is impossible.

To prove this write $m=D(2K)$, so $k=2m+1$ by rank two, including $D(\{0\})=1$. In such an atom remove $z$ zero-colour singletons modulo $2K$ and pair all other terms maximally. The number $s$ of remaining nonzero colours is 0 or 3. Counting the remaining triple as a block when present gives
$$
m+(1+z-s)/2+\mathbf1_{s=3}\le m .
$$
Thus $z=0,s=3$. The shape of the triple follows from its sum $V$. If $V\ne0$, the even-length sequence $C$ has two unpaired colours $u,v$, with $u+v=V$. Fix their representatives $r_u',r_v'$ and the other $m-2$ pair sums $D_0$ in $2K$. This case requires $m\ge2$.

By the ordinary rank-at-most-two completion lemma (companion paper, Lemma 2.4), one homomorphism on $2K$ maps all completions of $D_0$ to a common nonzero value $c$. Among the five remaining terms the repeated colour $t$ occurs three times, the others once. Any two of the three form a block with a complementary triple, so all three pair sums map to $c$. For any one term $z_1$ of these three, the identity $2z_1=(z_1+z_2)+(z_1+z_3)-(z_2+z_3)$ gives the same value $c$ on $2z_1$. If all three repetitions were possible, using $t=u,v,V$ in turn would give value $c$ on each of $2r_u',2r_v',2r_V'$, where $r_V'$ belongs to the last triple. But $r_u'+r_v'+r_V'$ is itself a block with a complementary pair there, hence maps to $c$. This gives $3c=2c$, impossible. We may fix one forbidden repetition $O$ for all partitions and all three original atoms.

## 5. Finite assertions and their mathematical interface

We use the verification described in [the accompanying README](README.md). The two required facts are that every normalized solution of the following necessary constraints belongs to the supplied roster, and that each row of that roster has a position whose every split admits a violating partition. Only the forward implications from an actual counterexample are needed.

**The eight positions.** Choose coordinates in $E$ sending the two missing colours of $R$ to $1,2$, in binary encoding with addition by exclusive-or. Thus $R$ has colours $3,4,5,6,7$ with sum $3$. A triple in (2) with a repeated colour must have colours $(3,t,t)$ for $t=1,\ldots,7$. With distinct colours, exactly two must lie in $R$, since flipping three points changes size five to four. The other is 1 or 2. The two points in $R$ must sum to 2 or 1 respectively, so the remaining possibilities up to permutation are
$$
 (1,4,6),\ (1,5,7),\ (2,4,5),\ (2,6,7).
$$
In all eleven cases, concatenate the five actual terms of $R$ with the triple, now working in $H/2K$. **Every** partition of these eight indexed positions into three nonempty blocks of zero $E$-sum gives three $F$-values subject to the same rule of Section 4. Indeed we have $k-3$ fixed blocks in $C$ and three new ones. The resulting $k$ block sums form an atom over $K$. There are no singleton blocks, so their sizes can only be $2,2,4$ or $2,3,3$.

In [extra.smt2](extra.smt2), the five-bit sort called H represents $H/2K$ with low three bits in $E$ and high two bits in $F$. The low-bit overlap of two terms contributes exactly its image under $\lambda$ as carry. The function tt represents $T_B=(0,V)-\sum R$ in this notation. Variables l, x and w represent $L_i,X_e,W_e$ respectively, **not** the original completing terms $x_e$. The constraints encode (1), the six distinct nonzero edge colours $a_{ij}=(L_i+L_j-W_{ij})\bmod K$, and the fifteen tests (2). In each test tri allows all permutations of sorted. Each call to valid tests the three indicated block sums for nonvanishing and absence of two copies of $O$. Their total is already $V$.

The normalizations preserve necessity. After fixing the missing colours, the possible kernel points $d$ have orbit representatives $1,3,4$. If $d=1$, the stabilizer of $1,2$ is transitive on the four points outside their span, so one may restrict $p$ to $1,2,3,5$. Label edge 01 by the smallest of the six colours, then edge 02 by the smallest of the four edges meeting 01, choosing its common endpoint as vertex 0. These are precisely the indicated strict comparisons. Changes of basis in $E$ preserving the kernel induce changes of basis on $F$. The three lifts of a basis of $E$ may independently be shifted by $F$. Since $3,4,5$ are independent, the three corresponding terms of $R$ may simultaneously be given high label zero. These are coordinate choices on finite quotients and do not assume arbitrary basis changes lift to automorphisms of the original $G$.

**The fourteen positions.** The first finite assertion places any actual normalized solution in the 64 rows of [roster.json](roster.json), all with $d=1$. For these rows use $P=G/2K=C_4\oplus C_8^2$, with $H/2K=2P$ and $F=4P$. In the coordinates of [witness.sql](witness.sql), a term encoded as $u+8c$ of $H/2K$ has coordinates
$$
 (2u_0,\ 2u_1+4c_0,\ 2u_2+4c_1)
$$
in $P$, with bits numbered from zero. This realizes the prescribed carries $\lambda(1)=0,\lambda(2)=1,\lambda(4)=2$. Such coordinates are available by lifting the chosen three basis representatives in $H/2K$ to half-elements in $P$. They generate $P$ since their images modulo $2P$ are independent, and their orders are $4,8,8$, respectively.

For the three independent edge colours $01,02,23$, reconstruct $s_{ij}$ as a half of $L_i+L_j-W_{ij}$. They are independent in $Q$, because the first two span the line at 0 and the third is off that line. Taking the least nonnegative halves in each coordinate loses no solutions. Any discrepancy from the true halves belongs to $P[2]\subset 2P$ and may independently be prescribed on this basis by a linear map $\rho:P/2P\to P[2]$. The automorphism $u\mapsto u+\rho(\bar u)$ fixes $2P$ pointwise and is its own inverse. Thus it adjusts all three choices simultaneously without changing the row. The other terms follow from
$$
 s_{03}=L_0-s_{01}-s_{02},\quad
 s_{12}=L_2-s_{02}-s_{23},\quad
 s_{13}=L_1-s_{01}-s_{12},\quad x_e=X_e-s_e .
$$

Choose any one position $r$ in $R$, denoting also its value by $r$. It came from two original positions, with images $w,r-w$ in $P$. Both are outside $2P$ by the first parity observation. There are $256-32=224$ choices of the first term $w$. Equal halves are allowed and their positions remain distinct. For each of the three opposite pairs form the list of twelve terms
$$
 s_{01},s_{02},s_{03},s_{23},s_{13},s_{12},\quad
 R\setminus\{r\}\ \text{in increasing colour order},\quad x_e,x_{e^*}.
$$
Adjoin $w,r-w$. This list of fourteen positions together with the fixed blocks of $C$ accounts for the whole atom $T x_e x_{e^*}$. In particular the fourteen terms sum to $V$ in $4P$. Every partition into three nonempty blocks whose sums belong to $4P$ must obey Section 4, by the same atom argument, now applied directly from $G$ to $K$.

For each row it suffices to exhibit **one** choice of $r$ for which **each** of the 224 possible $w$ fails on **some** opposite pair and **some** partition. The witnesses use disjoint masks $A,B$ on the twelve positions, with $A$ nonempty. The three blocks consist of $A$, then $B$ together with $w$, then the remaining positions together with $r-w$. This restricted family suffices for rejection even though it need not include every possible partition. In the SQL convention $w$ is encoded as $w_0+4w_1+32w_2$ in the cyclic coordinates, so the low bits tested are $1,4,32$. The second tag is the $4P$-value of the second block. A witness is a contradiction exactly when all three sums lie in $4P$ and at least one is zero or at least two equal $O$. The total $V$ determines the third value from the first two. The [certificate check](inspect.sql) reads the supplied [witnesses](witness.csv) and for $64\cdot224=14\,336$ distinct row and first-term pairs verifies the three sums directly. No choice of halves or ordering of equal values is discarded.

These two finite assertions exclude the last case, proving the theorem. This argument uses the companion paper and the finite checks documented in this directory. It does not rely on a conclusion about arbitrary powers of two.

## 6. Transfer

Let $j=3,4,5$, $n=4j$, and $M=C_n\oplus C_{na}\oplus C_{nb}$. We have $jM\simeq G$ and $M/jM\simeq C_j^3$. By Theorem 1.1 of the companion paper and the just-proved ordinary missing-sum assertion,
$$
 D(M)\le j(D(G)+2)-2=4j(1+a+b)-2 .
$$
The standard generators, each repeated one fewer time than its order, give the reverse bound. This proves the corollary for even $a$ with $a\mid b$. The case of unrestricted odd $a$ does not follow.
