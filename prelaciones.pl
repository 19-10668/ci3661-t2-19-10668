% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Gaston Garcia
%  Carnet: 1910668
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% aqui me base directamentee en uno de los ejemplos ed las laminas
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).
prelacion_total(A, B) :- prela(A, B).

% y aqui tambien jeje
cadena(A, B, Camino) :-
    camino_dfs(A, B, [A], Inversa),
    reverse(Inversa, Camino).

camino_dfs(A, A, Visitados, Visitados).
camino_dfs(A, B, Visitados, Camino):-
    prela(A, C),
    camino_dfs(C, B, [C | Visitados], Camino).
    

no_miembro(_, []).
no_miembro(X, [Y | Resto]) :-
    X \== Y, no_miembro(X, Resto).

% y aqui tambien x2
cadena_segura(A, B, Camino) :-
    camino_dfs_seguro(A, B, [A], Inversa),
    reverse(Inversa, Camino).

camino_dfs_seguro(A, A, Visitados, Visitados).
camino_dfs_seguro(A, B, Visitados, Camino):-
    prela(A, C),
    no_miembro(C, Visitados),
    camino_dfs(C, B, [C | Visitados], Camino).
    
