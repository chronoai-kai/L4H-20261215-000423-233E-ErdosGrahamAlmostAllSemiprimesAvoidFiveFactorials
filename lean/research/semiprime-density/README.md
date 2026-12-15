# Almost all semiprimes lie outside the five-factorial class

The proof uses Fedir Yudin’s Corollary 6.2 and the Brun–Titchmarsh inequality. The conclusion is the conjecture at the top of page 353 of Erdős and Graham’s paper. Let $F_5$ be the set of largest indices in square products of two to five distinct positive factorials. Write $s(v)$ for the squarefree part of $v$, $P(v)$ for its largest prime factor with $P(1)=1$, and $S(X)$ for the number of semiprimes at most $X$, counted once. [Erdős and Graham, 1976](https://users.renyi.hu/~p_erdos/1976-25.pdf#page=17) · [Yudin, Corollary 6.2](https://arxiv.org/pdf/2610.01899v1#page=12)

## Two adjacent pairs

Let $n=ap$, with distinct primes $13\le a<p$ and $p\ge47$. Suppose $n!(n-1)!m!(m-1)!c!$ is a square with $n-1>m>m-1>c\ge1$. Cancel the squared factorials. Then $s(c!)=s(nm)\le nm<n^2\le p^4$. If $c\ge p$, the sixth Ramanujan prime $R_6=47$ gives at least six primes in $(c/2,c]$, each to the first power in $c!$. This gives $s(c!)>(c/2)^6>p^4$. Hence $c<p$.

The prime $p$ occurs to the first power in $n$ and does not occur in $c!$, so $p$ divides $m$. Write $m=bp$ with $1\le b<a$. Consequently $s(c!)=s(ab)<a^2$ and $a\mid s(c!)$, which implies $c\ge a$. For $c\ge17$, the third Ramanujan prime $R_3=17$ gives $s(c!)>(c/2)^3>c^2\ge a^2$. The remaining case has $a=13$ and $13\le c\le16$. The squarefree parts of the four factorials are $3003,858,1430,1430$, each larger than $13^2$. Thus the proposed product cannot be a square. [Ramanujan primes](https://oeis.org/A104272)

## The smaller prime and the shifted squarefree part

Put $f(X)=X\log\log X/\log X$. We use $S(X)\gg f(X)$, which follows by counting primes $a\le X^{1/4}$ and $\sqrt X<p\le X/a$. The prime number theorem gives a uniform lower bound $\gg X/(a\log X)$ on the number of such $p$ for each $a$. Summing over $a$ gives the claimed lower bound by Mertens' estimate for prime reciprocals. The smaller prime of each product is unique.

Fix $0<\epsilon\le10^{-3}$ and consider $X/2<n\le X$. Prime squares and products with smaller prime at most 11 contribute $O(\sqrt X+X/\log X)$. If $P(n)\le X^{1-\epsilon/2}$, the smaller prime lies in $(X^{\epsilon/2}/2,\sqrt X]$. For each such prime $a$, the prime number theorem upper bound gives $O(X/(a\log X))$ possible larger primes. The sum of $1/a$ over this interval is $O_\epsilon(1)$ by Mertens’ estimate, so this case contributes $O_\epsilon(X/\log X)=o(f(X))$.

For the remaining $n=ap$, we have $a<X^{\epsilon/2}$. The number of integers $2\le n\le X$ with $s(n-1)\le X^{1/2}$ is $O(X^{3/4})$ by writing $n-1=du^2$. Summing $\lfloor\sqrt{X/d}\rfloor$ over $1\le d\le X^{1/2}$ gives this bound even without imposing squarefreeness on $d$. For all other integers with $P(s(n-1))\le X^{3\epsilon}$, put $Y=X^{3\epsilon}$. Then

$$
  \sum_{\substack{r\le Y\\r\text{ prime}\\r\mid n-1}}\log r
  \ge \log s(n-1) > \tfrac12\log X.
$$

To bound the sum of these weights over the semiprimes under consideration, sum first over primes $a\le X^{\epsilon/2}$ and $r\le Y$. When $r=a$ the congruence $ap\equiv1\pmod r$ has no solutions. For $r\ne a$, it puts $p\le X/a$ in one reduced residue class modulo $r$. Brun–Titchmarsh bounds its prime count by

$$
 \frac{2X/a}{(r-1)\log(X/(ar))}
 \le \frac{3X}{a(r-1)\log X},
$$

since $ar\le X^{7\epsilon/2}$ and $\epsilon\le10^{-3}$. We have enlarged the sum by dropping the lower limit on $p$. Thus the number of remaining exceptions with small $P(s(n-1))$ is at most

$$
 \frac{6X}{(\log X)^2}
 \left(\sum_{\substack{a\le X^{\epsilon/2}\\a\text{ prime}}}\frac1a\right)
 \left(\sum_{\substack{r\le Y\\r\text{ prime}}}\frac{\log r}{r-1}\right)
 \ll \left(\epsilon+\frac1{\log X}\right) f(X).
$$

The last inequality follows from bounding the prime reciprocal sum up to $X$ and applying $\sum_{r\le Y}\log r/(r-1)=\log Y+O(1)$ over primes. Its implicit bound is absolute. [Brun–Titchmarsh inequality](https://doi.org/10.1112/s0025579300004708) · [Yudin, Section 2.1](https://arxiv.org/pdf/2610.01899v1#page=4)

## Apply the two-block estimate

Yudin’s Corollary 6.2 applies to the surviving squarefree $n$. Its exceptional count is $X^{1/2+6\epsilon+o(1)}=o(f(X))$. It excludes every representation with two, three or four factorials and leaves only the two adjacent pairs analyzed above for a five-factor representation. Therefore the number of semiprimes in $(X/2,X]$ that belong to $F_5$ is at most $C\epsilon f(X)+o_\epsilon(f(X))$, for an absolute $C$.

For a global cutoff $N$, sum this estimate over $X=N/2^j$ down to $\sqrt N$. In this range $\log X\ge(\log N)/2$ and $\log\log X\le\log\log N$, so the sum of the $f(X)$ is at most $4f(N)$. For fixed $\epsilon$ the summed error is $o_\epsilon(f(N))$, and the tail below $\sqrt N$ is $O(\sqrt N)$. Divide by $S(N)\gg f(N)$ and let $\epsilon$ decrease to zero. This gives the claimed relative density zero.

Lean formalization awaits Yudin’s two-block estimate and the uniform prime count from Brun–Titchmarsh. This note and the accompanying Lean checks are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

To reproduce the local checks, use Lean 4.35.0 and Mathlib at `56a005855ea17e0b0958f73ec801ae140b0a1679`. Run `lake env lean` on each of `Counting.lean` and `SmallCofactor.lean` from the prepared Mathlib workspace.
