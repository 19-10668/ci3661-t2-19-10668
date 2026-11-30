% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Gaston Garcia
%  Carnet: 1910668
% =====================================================================
:- encoding(utf8).


comprimir(Lista, Resultado) :-
    comprimirCompa(Lista, [], Acc),
    reverse(Acc, Resultado).

comprimirCompa([], [], []).
comprimirCompa([], Accu, Accu).
comprimirCompa([X | Xs], [], Accu) :-
    comprimirCompa(Xs, [X-1], Accu).
comprimirCompa([X | Xs], [X-N | Resto], Accu) :-
    Acc is N + 1,
    comprimirCompa(Xs, [X-Acc | Resto], Accu).
comprimirCompa([X | Xs], [Y-N | Resto], Accu) :-
    X \== Y,
    comprimirCompa(Xs, [X-1 | [Y-N | Resto]], Accu).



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







