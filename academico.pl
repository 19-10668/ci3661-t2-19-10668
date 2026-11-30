% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Gaston Garcia
%  Carnet: 1910668
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% Profesor es el profesor del Estudiante si el Profesor dicto una materia que 
% ha visto o esta viendo el Estudiante. mu facil
profesor_de(Profesor, Estudiante):-
    dicta(Profesor, X), cursa(Estudiante, X).

% Un Estudiante a aprobado una Materia si ese Estudiante curso es Materia y 
% la nota es mayo o igual que 50. tambien mu facil
aprobado(Estudiante, Materia) :-
    cursa(Estudiante, Materia), nota(Estudiante, Materia, X), X >= 50.

% yo diria que regalado pero capaz hay una prueba secreta que me va a matar en escritas
% reglas porque son como muy faciles
aplazado(Estudiante) :-
    nota(Estudiante, _, X), X < 50.

% la unica que usa recursion eh
aprobo_todas(_, []).
aprobo_todas(Estudiante, [Materia | Materias]) :-
    nota(Estudiante, Materia, X), X >= 50,
    aprobo_todas(Estudiante, Materias).

% un Estudiante puede inscribir una Materia si la Materia tiene requisitos Y
el Estudiante a aprobafo todos sus requesitos
puede_inscribir(Estudiante, Materia) :-
    requisitos(Materia, Req), aprobo_todas(Estudiante, Req). 

% y cueno esta esta explicada en respuestas
companeros(E1, E2):-
    cursa(E1, M), cursa(E2, M), E1 \== E2.
