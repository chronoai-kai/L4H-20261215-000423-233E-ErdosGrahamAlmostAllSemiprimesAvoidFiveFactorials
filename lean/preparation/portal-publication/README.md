# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős and Graham’s conjecture that almost all semiprimes avoid representations with at most five factorials

## Original statement

    Let $S(n)$ count the semiprimes up to $n$ and let $A(n)$ count those belonging to $F_5$. Is it true that for every real $\delta>0$ there is a positive integer $N$ such that $A(n)<\delta S(n)$ for every integer $n\ge N$?

## Source or original work

    Paul Erdős and Ronald L. Graham, On products of factorials, 1976, p. 353, following the proof of Theorem 3.

## Definitions and assumptions

    A positive integer $m$ belongs to $F_5$ if for some $2\le j\le 5$ there are positive integers $1\le a_1<\cdots<a_j=m$ and an integer $y\ge 0$ with $\prod_{i=1}^{j}a_i!=y^2$. A semiprime here is an integer $m=pq$ for primes $p,q$, which may be equal. Count each integer once.

## Source attribution

Authors: Paul Erdős, Ronald L. Graham

Location: On products of factorials, printed p. 353, sentence on products of two primes after the proof of Theorem 3.

Erdős and Graham proved the fixed-cofactor result for 13 and stated the same argument applies to larger fixed primes. Rafik Zeraoulia explains how to sum finitely many fixed cofactors to improve the lower bound for the six-factor class.

Previous manuscript commit: `1c9db5962e5f3f0bdc0aeb2efe8d497adb30f0bb`

## 中文题名

埃尔德什和格雷厄姆关于几乎所有半素数都无至多五项阶乘表示的猜想

## 中文题面

记 $S(n)$ 为不超过 $n$ 的半素数的个数，记 $A(n)$ 为其中属于 $F_5$ 的个数。是否对每个实数 $\delta>0$ 都存在正整数 $N$，使所有整数 $n\ge N$ 都满足 $A(n)<\delta S(n)$？

## 中文假设

若存在 $2\le j\le 5$、正整数 $1\le a_1<\cdots<a_j=m$ 和非负整数 $y$，使 $\prod_{i=1}^{j}a_i!=y^2$，就记正整数 $m\in F_5$。半素数是能写成 $m=pq$ 的整数，其中 $p,q$ 是素数，允许相等。同一个整数只计一次。

## 中文来源说明

保罗·埃尔德什、罗纳德·L·格雷厄姆，《论阶乘的乘积》，1976 年，第 353 页，定理三的证明之后。

## Mathematical value

The conjecture tests how often six factors are necessary within the semiprimes. A solution must compare counts in the full semiprime class, including the range with varying cofactors.

## 中文价值说明

该猜想检验半素数中有多大比例必须用六项。解答须比较整个半素数类的计数，并覆盖两个素因子都可以变化的范围。
