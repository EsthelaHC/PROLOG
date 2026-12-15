% Ejercicio 8: nobles, plebeyos, damas y rufianes.
% Conocimiento directo.
rufian(bertoldo).
rufian(bartolo).

noble(romeo).
noble(bertoldo).

plebeyo(bartolo).

dama(gertrudis).
dama(julieta).

hermosa(julieta).

% Conocimiento inferido.
desea(Persona, Dama) :-
    plebeyo(Persona),
    dama(Dama).

desea(Persona, Dama) :-
    noble(Persona),
    dama(Dama),
    hermosa(Dama).

rapta(Persona, OtraPersona) :-
    rufian(Persona),
    desea(Persona, OtraPersona).
