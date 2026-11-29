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
    write(X),
    nl,
    comprimir(Xs, [X-1], Accu).
comprimir([X | Xs], [X-N | Resto], Accu) :-
    write(X),
    write(N),
    nl,
    Acc is N + 1,
    comprimir(Xs, [X-Acc | Resto], Accu).
comprimir([X | Xs], [Y-N | Resto], Accu) :-
    X \== Y,
    write(X),
    write(N),
    write(Y),
    nl,
    comprimir(Xs, [X-1 | [Y-N | Resto]], Accu).


% [a,a,a,a,r,r,a,a,v]
% [a-4, r-2, a-2, v-1]










% expandir(+Comprimida, ?Lista)
