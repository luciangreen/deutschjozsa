# Proof: deutschjozsa

## Specification

`run(T, C)`. T is the truth table of f: {0,1}^n → {0,1}, with the promise that f is constant or balanced. C is `constant` if all entries are equal and `balanced` otherwise.

## Proof

**Correctness.** Under the promise, f is constant exactly when the sum S of its outputs is 0 or N. A balanced f has S = N/2, which is neither 0 nor N when N ≥ 2. So the test decides the promise problem.

**Quantum link.** The Deutsch–Jozsa amplitude of |0…0⟩ is (1/N)·Σ(−1)^{f(x)}. The `amplitude_rule` lemma checks that this sum is ±N for constant tables and 0 for balanced ones. This is why a single quantum query decides the problem.

**Determinism.** A single if-then-else; there is no recursion.

## Lemmas (machine-checked on all 200 pairs)

- `promise_respected`
- `negation_invariant`
- `amplitude_rule`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
