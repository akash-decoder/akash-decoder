# Three proofs to work through

Run `lake build` from the project directory. Open a source file in the Lean editor or run `lake env lean Proofs/Scoring.lean` after each change. Try the exercises in a scratch copy.

## 1. Can an incomplete prediction get a perfect score?

[Scoring.lean](../Proofs/Scoring.lean) separates a raw count, `hits`, from the public function, `score`.

For labels `101` and predictions `10`, the common prefix contains two matches. Computing accuracy over just those two pairs gives 100%. The missing third prediction changes the meaning of that result. The public function compares lengths first and returns `none` here.

The main theorem says

```lean
score xs ys = some xs.length ↔ xs = ys
```

Read the forward direction from the outside in.

1. `accepted_iff` gives equal lengths and the exact hit count.
2. `full_hits` uses induction on the actual labels. Generalising the predictions lets the induction hypothesis apply to the shorter prediction list.
3. Unequal heads contribute zero. The tail has only $n$ positions left, so `hits_bound` rules out a count of $n+1$.
4. Equal heads contribute one. Remove that point and apply the induction hypothesis to the tails.

In reverse, substitute equal lists and use `hits_self`. No bound on list length is needed.

**Try it.** Remove the equal-length hypothesis from `full_hits`. Find a counterexample with one label and two predictions. Now explain why `merge_batches` requires each batch to be valid separately. Two batches with opposite length errors can look valid after concatenation.

## 2. Why does the mean minimise squared error?

[Loss.lean](../Proofs/Loss.lean) uses rationals. For observations $x_i$, define $L(c)=∑_i (x_i-c)^2$. The key step is to add and subtract a reference value $m$ inside every square. After summing, the identity is

$$
L(c) = L(m) + n(c-m)^2 + 2(m-c)\left(\sum_i x_i - nm\right).
$$

The theorem `shift` proves this by list induction. For the inductive step, expand the head term, rewrite the tail with the induction hypothesis, and use `ring` to check the polynomial identity. The algebraic tactic needs that inductive structure supplied first.

If $∑_i x_i=nm$, the last term vanishes. The remaining difference is nonnegative. When $n>0$, equality forces $c=m$. The empty list has zero loss at every centre, so uniqueness needs the length hypothesis.

**Try it.** For the sample $[1,2,6]$, the mean is 3. Moving the centre to 4 raises the loss from 14 to 17. Predict the increase at 5 using `excess` before expanding the squares.

## 3. Where does the factor of six come from?

[Sequences.lean](../Proofs/Sequences.lean) constructs a divisibility witness. Write $T(n)=n(n+1)(n+2)$. The difference $T(n+1)-T(n)$ equals $3(n+1)(n+2)$. The triangular number formula shows that the consecutive pair equals twice an integer.

If $T(n)=6q$ and $(n+1)(n+2)=2p$, then $T(n+1)=6(q+p)$. That is the witness supplied by `refine ⟨q + p, ?_⟩`. Lean checks the addition identity directly, avoiding subtraction on natural numbers.

**Try it.** At $n=3$, compute $q$ and $p$, then verify the witness for $T(4)$. Compare this inductive proof with `squares_divisible`, which can read its witness directly from a closed form.

## How to challenge the verifier

Run `python3 -m unittest discover -s tests -v`. The negative controls send deliberately broken examples to separate Lean processes. The tests check the reason each example fails. No broken declaration enters the compiled proof library.

A theorem can be true but answer the wrong question. Review the statement, its hypotheses and the definitions it mentions before trusting the audit. For example, two empty lists have zero matches. The count makes sense even though percentage accuracy would require a separate denominator policy.
