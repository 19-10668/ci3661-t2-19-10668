% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Gaston Garcia
%  Carnet: 1910668
% =====================================================================
:- encoding(utf8).


compriCompa(Lista, Resultado) :-
    comprimir(Lista, [], Acc),
    reverse(Acc, Resultado).

comprimir([], [], []).
comprimir([], Accu, Accu).
comprimir([X | Xs], [], Accu) :-
    comprimir(Xs, [X-1], Accu).
comprimir([X | Xs], [X-N | Resto], Accu) :-
    Acc is N + 1,
    comprimir(Xs, [X-Acc | Resto], Accu).
comprimir([X | Xs], [Y-N | Resto], Accu) :-
    X \== Y,
    comprimir(Xs, [X-1 | [Y-N | Resto]], Accu).



expandir([], []).
expandir([X-N | Resto], ListaDescomprimida) :-
    repetirElem(X, N, Cabeza),
    expandir(Resto, Cola),
    append(Cabeza, Cola, ListaDescomprimida).

repetirElem(_, 0, []) :- !.
repetirElem(X, N, [X | Xs]) :-
    N > 0,
    N1 is N - 1,
    repetirElem(X, N1, Xs).







