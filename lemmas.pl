% Machine-checked lemmas for deutschjozsa: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(promise_respected).
lemma_name(negation_invariant).
lemma_name(amplitude_rule).

lemma(promise_respected, T, C) :- sum_list(T, S), length(T, N),
    ( C == constant -> (S =:= 0 ; S =:= N) ; C == balanced, 2*S =:= N ).
% flipping every output preserves the class (f and not-f have the same class)
lemma(negation_invariant, T, C) :- maplist(flip, T, T2), run(T2, C2), C2 == C.
% the quantum answer: amplitude of |0..0> after H^n U_f H^n is (1/2^n) sum (-1)^f(x),
% which is +-1 for constant and 0 for balanced
lemma(amplitude_rule, T, C) :- foldl(sgn, T, 0, A), length(T, N),
    ( C == constant -> abs(A) =:= N ; A =:= 0 ).
flip(X, Y) :- Y is 1 - X.
sgn(X, A0, A) :- A is A0 + (1 - 2*X).
