# Árbol familiar en Prolog

Hechos y reglas para representar a la familia de Esthela y consultar parentescos.

## Hechos

```prolog
% Padres de Esthela y sus hermanas
padre(manuel, esthela).
padre(manuel, erika).
padre(manuel, celeste).
madre(norma, esthela).
madre(norma, erika).
madre(norma, celeste).

% Abuelos paternos inventados
padre(jorge, manuel).
madre(ana, manuel).

% Abuelos maternos inventados
padre(ricardo, norma).
madre(sofia, norma).
```

## Reglas

```prolog
progenitor(X, Y) :- padre(X, Y).
progenitor(X, Y) :- madre(X, Y).

hermana(X, Y) :-
    padre(P, X), padre(P, Y),
    madre(M, X), madre(M, Y),
    X \= Y.

abuelo(X, Y) :- padre(X, Z), progenitor(Z, Y).
abuela(X, Y) :- madre(X, Z), progenitor(Z, Y).
```

## Consultas de ejemplo

```prolog
?- progenitor(norma, esthela).
?- hermana(erika, esthela).
?- hermana(celeste, erika).
?- abuelo(jorge, esthela).
?- abuela(sofia, celeste).
```

