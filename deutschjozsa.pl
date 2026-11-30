%% deutschjozsa - Deutsch–Jozsa promise classifier (classical oracle reference)
%% Based on: iq, pl2q
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Table, Class) :-
    sum_list(Table, S), length(Table, N),
    ( ( S =:= 0 ; S =:= N ) -> Class = constant ; Class = balanced ).
