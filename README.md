# deutschjozsa

Deutsch–Jozsa promise classifier (classical oracle reference)

Decides whether an oracle's truth table is constant or balanced, under the Deutsch–Jozsa promise. This is the classical reference that the quantum circuit answers with a single query.

Based on: iq, pl2q

## Usage

```prolog
?- consult('deutschjozsa.pl').

?- run([0,0], Out).
Out = constant.

?- run([1,1], Out).
Out = constant.

?- run([0,1], Out).
Out = balanced.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `deutschjozsa.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
