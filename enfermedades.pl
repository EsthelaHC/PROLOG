% Ejercicio 1: enfermedades, sintomas y farmacos.
% Conocimiento directo.
padece(pedro, gripe).
padece(pedro, hepatitis).
padece(juan, hepatitis).
padece(maria, gripe).
padece(carlos, intoxicacion).

sintoma(fiebre, gripe).
sintoma(cansancio, hepatitis).
sintoma(diarrea, intoxicacion).
sintoma(cansancio, gripe).

suprime(aspirina, fiebre).
suprime(lomotil, diarrea).

% Conocimiento inferido.
tiene_sintoma(Persona, Sintoma) :-
    padece(Persona, Enfermedad),
    sintoma(Sintoma, Enfermedad).

alivia(Farmaco, Enfermedad) :-
    sintoma(Sintoma, Enfermedad),
    suprime(Farmaco, Sintoma).

debe_tomar(Persona, Farmaco) :-
    padece(Persona, Enfermedad),
    alivia(Farmaco, Enfermedad).

comparte_sintoma(Persona1, Persona2, Sintoma) :-
    tiene_sintoma(Persona1, Sintoma),
    tiene_sintoma(Persona2, Sintoma),
    Persona1 \= Persona2.
