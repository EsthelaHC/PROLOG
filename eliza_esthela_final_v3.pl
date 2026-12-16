:- use_module(library(readln)).

eliza :-
    writeln('Hola, mi nombre es Eliza, tu chatbot.'),
    writeln('Escribe en minusculas y sin punto al final.'),
    writeln('Puedes escribir: eliza revisar sintomas'),
    writeln('Tambien puedes escribir: eliza akinator o eliza mostrar familia'),
    readln(Input),
    eliza(Input), !.

eliza([adios]) :-
    writeln('Adios. Espero haberte ayudado.'), !.

eliza([adios, '.']) :-
    writeln('Adios. Espero haberte ayudado.'), !.

eliza(Input) :-
    template(Stim, Resp, IndStim),
    match(Stim, Input), !,
    replace0(IndStim, Input, 0, Resp, R),
    writeln(R),
    readln(Input1),
    eliza(Input1).

eliza(_) :-
    writeln('Por favor, explica un poco mas.'),
    readln(Input),
    eliza(Input).

% Plantillas originales del profesor
template([hola, mi, nombre, es, s(_), '.'], ['Hola', 0, 'Como', estas, tu, '?'], [4]).
template([buendia, mi, nombre, es, s(_), '.'], ['Buen', dia, 0, 'Como', estas, '?'], [4]).
template([hola, ',', mi, nombre, es, s(_), '.'], ['Hola', 0, 'Como', estas, tu, '?'], [5]).
template([buendia, ',', mi, nombre, es, s(_), '.'], ['Buen', dia, 0, 'Como', estas, '?'], [5]).
template([hola, s(_), yo, soy, s(_), '.'], [hola, 1, yo, soy, 0, '?'], [1, 4]).
template([yo, s(_), tu, '.'], [por, que, 0, yo, '?'], [1]).
template([yo, soy, s(_), '.'], [por, que, eres, tu, 0, '?'], [2]).
template([te, gustan, las, s(_), _], [flagLike], [3]).
template([te, gustan, los, s(_), _], [flagLike], [3]).
template([tu, puedes, s(_), _], [flagDo], [2]).
template([tu, eres, s(_), _], [flagEres], [2]).
template([que, eres, tu, s(_)], [flagIs], [3]).
template([eres, s(_), '?'], [flagEres], [1]).
template([como, estas, tu, '?'], [yo, estoy, bien, ',', gracias, por, preguntar, '.'], []).
template([yo, pienso, que, _], [bueno, esa, es, tu, opinion], []).
template([porque, _], [esa, no, es, una, buena, razon, '.'], []).
template([i, have, s(_), with, s(_), '.'], ['You', have, to, deal, with, your, 0, and, your, 1, in, a, mature, way, '.'], [2, 4]).
template([i, s(_), _], [i, can, recommend, you, a, book, about, that, issue], []).
template([please, s(_), _], ['No', i, can, not, help, ',', i, am, just, a, machine], []).
template([tell, me, a, s(_), _], ['No', i, can, not, ',', i, am, bad, at, that], []).

template([buendia, _], ['Buen', dia, 'Como', estas, tu, '?'], []).

template([hola, _], ['Hola', 'Como', estas, tu, '?'], []).

% 20 plantillas nuevas: saludos
template([hey], [hola, ',', que, gusto, saludarte, '.'], []).
template([holi], [holi, ',', como, va, tu, dia, '?'], []).
template([que, onda], [todo, bien, ',', y, tu, '?'], []).
template([mucho, gusto], [el, gusto, es, mio, '.'], []).
template([como, te, va], [muy, bien, ',', gracias, por, preguntar, '.'], []).

% Escuela
template([tengo, examen, de, s(_)], [ya, estudiaste, para, 0, '?'], [3]).
template([se, me, dificulta, s(_)], [que, parte, de, 0, se, te, dificulta, '?'], [3]).
template([estoy, aprendiendo, s(_)], [que, es, lo, mas, interesante, de, 0, '?'], [2]).
template([termine, mi, tarea, de, s(_)], [fue, dificil, la, tarea, de, 0, '?'], [4]).
template([necesito, practicar, s(_)], [como, piensas, practicar, 0, '?'], [2]).

% Gustos
template([adoro, s(_)], [que, es, lo, que, mas, te, gusta, de, 0, '?'], [1]).
template([me, interesa, s(_)], [como, comenzo, tu, interes, por, 0, '?'], [2]).
template([mi, serie, favorita, es, s(_)], [que, personaje, te, gusta, de, 0, '?'], [4]).
template([escucho, musica, de, s(_)], [cual, es, tu, cancion, favorita, de, 0, '?'], [3]).
template([quisiera, aprender, s(_)], [que, te, gustaria, hacer, primero, para, aprender, 0, '?'], [2]).

% Planes y emociones
template([quiero, visitar, s(_)], [por, que, quieres, visitar, 0, '?'], [2]).
template([voy, a, preparar, s(_)], [para, quien, vas, a, preparar, 0, '?'], [3]).
template([me, emociona, s(_)], [que, es, lo, mejor, de, 0, '?'], [2]).
template([me, preocupa, s(_)], [por, que, te, preocupa, 0, '?'], [2]).
template([tengo, miedo, de, s(_)], [desde, cuando, tienes, miedo, de, 0, '?'], [3]).

% Familia
template([eliza, quien, es, la, madre, de, s(_)], [flagfam, madre], [6]).
template([eliza, quienes, son, las, hermanas, de, s(_)], [flagfam, hermanas], [6]).
template([eliza, quienes, son, los, hermanos, de, s(_)], [flagfam, hermanos], [6]).
template([eliza, quienes, son, las, hijas, de, s(_)], [flagfam, hijas], [6]).
template([eliza, quienes, son, los, hijos, de, s(_)], [flagfam, hijos], [6]).

template([eliza, quien, es, el, padre, de, s(_)], [flagfam, padre], [6]).
template([eliza, cuantas, hijas, tiene, s(_)], [flagcuenta], [4]).
template([eliza, s(_), es, madre, de, s(_)], [flagrel, madre], [1, 5]).
template([eliza, s(_), es, padre, de, s(_)], [flagrel, padre], [1, 5]).
template([eliza, s(_), es, hermana, de, s(_)], [flagrel, hermana], [1, 5]).
template([eliza, mostrar, familia], [flagmostrar], []).

% Akinator
template([eliza, akinator], [flagakinator], []).
template([eliza, jugar, akinator], [flagakinator], []).

% Consulta medica
template([eliza, revisar, sintomas], [flagmed], []).
template([eliza, tengo, sintomas], [flagmed], []).
template([eliza, diagnostico], [flagmed], []).
template([eliza, que, es, hepatitis, a], [flagmedinfo, informacion, hepatitis_a], []).
template([eliza, cuidados, de, hepatitis, a], [flagmedinfo, cuidado, hepatitis_a], []).
template([eliza, sintomas, de, hepatitis, a], [flagmedinfo, sintomas, hepatitis_a], []).
template([eliza, especialista, de, hepatitis, a], [flagmedinfo, especialistas, hepatitis_a], []).
template([eliza, que, es, s(_)], [flagmedinfo, informacion], [3]).
template([eliza, cuidados, de, s(_)], [flagmedinfo, cuidado], [3]).
template([eliza, sintomas, de, s(_)], [flagmedinfo, sintomas], [3]).
template([eliza, especialista, de, s(_)], [flagmedinfo, especialistas], [3]).
template([eliza, especialista, para, s(_)], [flagmedinfo, especialistas_sintoma], [3]).
template([eliza, enfermedades], [flagenfermedades], []).

% Base de conocimientos familiar
madre(norma, esthela).
madre(norma, erika).
madre(norma, celeste).

padre('no tiene', esthela).
padre('no tiene', erika).
padre('no tiene', celeste).
padre('no tiene', norma).

hermana(X, Y) :- madre(M, X), madre(M, Y), X \= Y.

familia(madre, X, R) :- findall(Y, madre(Y, X), R).
familia(padre, X, R) :- findall(Y, padre(Y, X), R).
familia(hijas, X, R) :- bagof(Y, madre(X, Y), R), !.
familia(hijas, _, []).
familia(hijos, X, R) :- familia(hijas, X, R).
familia(hermanas, X, R) :- findall(Y, hermana(Y, X), R).
familia(hermanos, X, R) :- familia(hermanas, X, R).

% Respuestas familiares en forma de listas, como en las plantillas.
respuesta_familia(padre, X, ['no tiene'], [X, 'no tiene', padre]) :- !.
respuesta_familia(padre, X, L, R) :- flatten([el, padre, de, X, es, L], R), !.
respuesta_familia(madre, X, L, R) :- flatten([la, madre, de, X, es, L], R), !.
respuesta_familia(Relacion, X, L, R) :- flatten([Relacion, de, X, son, L], R).

% Comprobar parentesco entre dos personas.
elizafam(padre, 'no tiene', _, [no, es, un, nombre, de, persona]) :- !.
elizafam(Relacion, X, Y, [si, X, es, Relacion, de, Y]) :- call(Relacion, X, Y), !.
elizafam(_, _, _, [no, tengo, registrada, esa, relacion]).

% Mostrar todos los hechos con retroceso.
mostrar_familia :- madre(X, Y), padre(P, Y), writeln([Y, madre, X, padre, P]), fail.
mostrar_familia :- padre(P, norma), writeln([norma, padre, P]).

% Conocimientos medicos (orientacion, no diagnostico)
enfermedad(hepatitis_a).
enfermedad(osteoporosis).

sintomade(cansancio, hepatitis_a).
sintomade(nauseas, hepatitis_a).
sintomade(dolor_abdominal, hepatitis_a).
sintomade(fiebre, hepatitis_a).
sintomade(orina_oscura, hepatitis_a).
sintomade(ictericia, hepatitis_a).

sintomade(fractura_leve, osteoporosis).
sintomade(perdida_estatura, osteoporosis).
sintomade(espalda_encorvada, osteoporosis).
sintomade(dolor_espalda, osteoporosis).

pregunta(cansancio, 'Tienes cansancio inusual? (si/no)').
pregunta(nauseas, 'Tienes nauseas? (si/no)').
pregunta(dolor_abdominal, 'Tienes dolor abdominal? (si/no)').
pregunta(fiebre, 'Tienes fiebre? (si/no)').
pregunta(orina_oscura, 'Tu orina esta muy oscura? (si/no)').
pregunta(ictericia, 'Tienes los ojos o la piel amarillos? (si/no)').
pregunta(fractura_leve, 'Has sufrido una fractura con un golpe leve? (si/no)').
pregunta(perdida_estatura, 'Has notado que has perdido estatura? (si/no)').
pregunta(espalda_encorvada, 'Has notado tu espalda mas encorvada? (si/no)').
pregunta(dolor_espalda, 'Tienes dolor de espalda persistente o repentino? (si/no)').

informacion(hepatitis_a, 'La hepatitis A es una infeccion del higado causada por un virus. Se transmite por contacto cercano o alimentos y agua contaminados.').
informacion(osteoporosis, 'La osteoporosis debilita los huesos y aumenta el riesgo de fracturas. Puede no producir sintomas hasta que ocurre una fractura.').

cuidado(hepatitis_a, 'Consulta pronto a un medico para una prueba de sangre. Descansa, hidrátate, evita alcohol y no tomes medicamentos sin consultar. Lava tus manos y no prepares alimentos para otros si hay sospecha de infeccion.').
cuidado(osteoporosis, 'Consulta por una evaluacion y una densitometria osea si corresponde. Cuida tu alimentacion, calcio y vitamina D; realiza actividad fisica segura y evita caidas. No te automediques.').

especialistade(medicina_general, hepatitis_a).
especialistade(gastroenterologia, hepatitis_a).
especialistade(medicina_general, osteoporosis).
especialistade(endocrinologia, osteoporosis).
especialistade(reumatologia, osteoporosis).

% Reglas del sistema experto
buscar([], _, 0).
buscar([X|Xs], E, P) :-
    buscar(Xs, E, S),
    (sintomade(X, E) -> P is S + 1 ; P is S).

cantSint(E, C) :-
    findall(X, sintomade(X, E), Lista),
    length(Lista, C).

diagnostico(Sintomas, E, K) :-
    enfermedad(E),
    buscar(Sintomas, E, P),
    cantSint(E, T),
    T > 0,
    K is P * 100 / T.

% Consultas del sistema experto: coincidencias, no probabilidad clinica.
sintomas(E, R) :- enfermedad(E), findall(S, sintomade(S, E), R).
especialistas(E, R) :- enfermedad(E), findall(M, especialistade(M, E), R).
atiende_especialista(M, S) :- sintomade(S, E), especialistade(M, E).
especialistas_sintoma(S, R) :- bagof(M, atiende_especialista(M, S), L), sort(L, R).

diagnostico_basico(Sintomas, E) :- enfermedad(E), buscar(Sintomas, E, P), P > 0.
diagnostico_completo(Sintomas, E) :- sintomas(E, L), todos_confirmados(L, Sintomas).
todos_confirmados([], _).
todos_confirmados([X|Xs], L) :- member(X, L), todos_confirmados(Xs, L).

% Criterios didacticos, no reglas clinicas.
distincion_fuerte(S, hepatitis_a) :-
    buscar(S, hepatitis_a, H),
    (H >= 3 ; (H >= 2, (member(ictericia, S) ; member(orina_oscura, S)))), !.
distincion_fuerte(S, osteoporosis) :-
    buscar(S, osteoporosis, O), O >= 2,
    (member(fractura_leve, S) ; member(perdida_estatura, S) ; member(espalda_encorvada, S)), !.

diagnostico_exclusivo(S, E) :-
    enfermedad(E), distincion_fuerte(S, E),
    \+ (enfermedad(Otra), Otra \= E, distincion_fuerte(S, Otra)).

arbol_diagnostico(S, E) :- diagnostico_exclusivo(S, E), !.
arbol_diagnostico(_, indeterminado).

resultado(S, E) :- arbol_diagnostico(S, E).

% Maplist genera una fila de coincidencias para cada enfermedad.
resumen(S, E, [E, P, de, T, coincidencias, K, porcentaje, Estado]) :-
    buscar(S, E, P), cantSint(E, T), diagnostico(S, E, K),
    estado_coincidencias(S, E, Estado).

estado_coincidencias(S, E, completa) :- diagnostico_completo(S, E), !.
estado_coincidencias(S, E, parcial) :- diagnostico_basico(S, E), !.
estado_coincidencias(_, _, ninguna).

reporte(S) :-
    findall(E, enfermedad(E), L),
    maplist(resumen(S), L, R),
    writeln('Coincidencias con la base de conocimientos (no probabilidad clinica):'),
    writeln(R).

revisar_sintomas :-
    writeln('Este cuestionario es educativo y no sustituye un diagnostico medico.'),
    writeln('Contesta cada pregunta con si o no.'),
    findall(S, pregunta(S, _), Preguntas),
    preguntar(Preguntas, Sintomas),
    reporte(Sintomas),
    resultado(Sintomas, E),
    mostrar_resultado(E),
    avisos(Sintomas),
    writeln('Puedes seguir conversando o escribir adios.').

preguntar([], []).
preguntar([S|Resto], Confirmados) :-
    pregunta(S, Texto),
    writeln(Texto),
    leer_respuesta(Respuesta),
    preguntar(Resto, Siguientes),
    (Respuesta == si -> Confirmados = [S|Siguientes] ; Confirmados = Siguientes).

leer_respuesta(R) :-
    readln(Input),
    ((Input == [si] ; Input == [s]) -> R = si
    ; (Input == [no] ; Input == [n]) -> R = no
    ; writeln('Responde solamente si o no.'), leer_respuesta(R)).

mostrar_resultado(indeterminado) :-
    writeln('Resultado: coincidencias insuficientes o ambiguas.'),
    writeln('Esto no descarta ninguna enfermedad. Consulta a un medico si tienes molestias.').

mostrar_resultado(E) :-
    enfermedad(E),
    writeln([coincidencias, orientativas, con, E]),
    informacion(E, Info), writeln(Info),
    recomendacion(E, Consejo, Medicos),
    writeln(Consejo), writeln([especialidades, Medicos]),
    writeln('El resultado no confirma una enfermedad.').

recomendacion(E, Consejo, Medicos) :- cuidado(E, Consejo), especialistas(E, Medicos).

% Avisos independientes del resultado del cuestionario.
riesgo(S, hepatitis_a, ictericia) :- member(ictericia, S).
riesgo(S, osteoporosis, fractura_leve) :- member(fractura_leve, S).

avisos(S) :-
    riesgo(S, _, A), aviso(A), fail.
avisos(_).

aviso(ictericia) :- writeln('Por la coloracion amarilla de ojos o piel, busca valoracion medica pronta.').
aviso(fractura_leve) :- writeln('Si sospechas una fractura reciente, busca atencion medica sin demora.').

% Akinator de animales: mismo arbol del archivo Lisp.
akinator :-
    arbol_animales(A),
    findall(X, animal_del_arbol(A, X), Lista),
    sort(Lista, Animales),
    nl,
    writeln('Vamos a jugar!'),
    nl,
    writeln('Piensa en alguno de estos animales y lo adivinare:'),
    nl,
    mostrar_animales(Animales),
    nl,
    writeln('Responde cada pregunta con si o no.'),
    nl,
    recorrer_arbol(A).

% Mostrar los animales numerados en tres columnas.
mostrar_animales(Animales) :-
    length(Animales, N),
    Filas is (N + 2) // 3,
    mostrar_filas(0, Filas, Animales).

mostrar_filas(I, Filas, _) :- I >= Filas, !.
mostrar_filas(I, Filas, Animales) :-
    J is I + Filas,
    K is J + Filas,
    columna_animal(I, Animales, A),
    columna_animal(J, Animales, B),
    columna_animal(K, Animales, C),
    format('~a~t~23|~a~t~46|~a~n', [A, B, C]),
    I1 is I + 1,
    mostrar_filas(I1, Filas, Animales).

columna_animal(I, Animales, Texto) :-
    nth0(I, Animales, Animal),
    N is I + 1,
    format(atom(Texto), '~d. ~a', [N, Animal]), !.
columna_animal(_, _, '').

% Obtener los animales de las hojas del arbol.
animal_del_arbol(resultado(X), X).
animal_del_arbol(pregunta(_, Si, _), X) :- animal_del_arbol(Si, X).
animal_del_arbol(pregunta(_, _, No), X) :- animal_del_arbol(No, X).

recorrer_arbol(resultado(A)) :- writeln([mi, respuesta, es, A]).
recorrer_arbol(pregunta(Texto, Si, No)) :-
    writeln(Texto), leer_respuesta(R), rama(R, Si, No, A), recorrer_arbol(A).

rama(si, Si, _, Si).
rama(no, _, No, No).

arbol_animales(
    pregunta('Vive principalmente en el agua?',
        pregunta('Es mamifero?',
            pregunta('Suele medir mas de cinco metros cuando es adulto?',
                pregunta('Tiene coloracion blanca y negra muy marcada?',
                    resultado(orca), resultado('ballena azul')),
                pregunta('Tiene aleta dorsal?',
                    resultado('delfin comun'), resultado(manati))),
            pregunta('Tiene columna vertebral?',
                pregunta('Su esqueleto es de cartilago?',
                    resultado(tiburon), resultado('pez payaso')),
                pregunta('Tiene ocho brazos?',
                    resultado(pulpo), resultado(medusa)))),
        pregunta('Puede volar?',
            pregunta('Es un ave?',
                pregunta('Es principalmente nocturna?',
                    resultado(buho), resultado(aguila)),
                pregunta('Produce miel?',
                    resultado(abeja), resultado(mariposa))),
            pregunta('Es una mascota domestica comun?',
                pregunta('Ladra?', resultado(perro), resultado(gato)),
                pregunta('Tiene rayas en el cuerpo?',
                    resultado(cebra), resultado(elefante)))))).

% Lo que le gusta, hace y es Eliza
elizaLikes(X, R) :- likes(X), R = [si, me, gustan, X].
elizaLikes(X, R) :- \+ likes(X), R = [no, me, gustan, X].
likes(apples).
likes(ponies).
likes(zombies).
likes(manzanas).
likes(computadoras).
likes(carros).

elizaDoes(X, R) :- does(X), R = [si, puedo, X].
elizaDoes(X, R) :- \+ does(X), R = [no, puedo, X].
does(study).
does(cook).
does(work).

elizaIs(X, R) :- is0(X), R = [si, soy, X].
elizaIs(X, R) :- \+ is0(X), R = [no, soy, X].
is0(dumb).
is0(weird).
is0(nice).
is0(fine).
is0(happy).
is0(redundant).

% Identidad de Eliza, separada de lo que hace.
eres(chatbot).
eres(maquina).
elizaEres(X, R) :- (eres(X) ; is0(X)), R = [si, soy, X], !.
elizaEres(X, R) :- R = [no, soy, X].

% Coincidencias del profesor
match([], []).
match([], _) :- true.
% Permitir omitir el signo o el comodin final.
match([S], []) :- var(S), !.
match([S], []) :- member(S, ['.', '?', '!']), !.
match([S|Stim], [I|Input]) :-
    atom(S),
    S == I,
    match(Stim, Input), !.
match([S|Stim], [_|Input]) :-
    \+ atom(S),
    match(Stim, Input), !.

% Flags sin palabras que recuperar: se procesan antes de la regla general.
replace0([], _, _, [flagmed], [fin, de, la, consulta, medica]) :- revisar_sintomas, !.
replace0([], _, _, [flagakinator], [podemos, jugar, otra, vez]) :- akinator, !.
replace0([], _, _, [flagmostrar], [fin, de, la, consulta, familiar]) :- mostrar_familia, !.
replace0([], _, _, [flagmedinfo, Consulta, E], R) :- call(Consulta, E, R), !.
replace0([], _, _, [flagenfermedades], R) :- findall(E, enfermedad(E), R), !.
replace0([], _, _, Resp, R) :- append(Resp, [], R), !.

replace0([I], Input, _, [flagmedinfo, Consulta], R) :-
    nth0(I, Input, E),
    (call(Consulta, E, R) -> true ; R = [no, conozco, esa, enfermedad]), !.
replace0([I, J], Input, _, [flagrel, Relacion], R) :-
    nth0(I, Input, X), nth0(J, Input, Y), elizafam(Relacion, X, Y, R), !.
replace0([I], Input, _, [flagcuenta], R) :-
    nth0(I, Input, X), familia(hijas, X, L), length(L, N),
    R = [X, tiene, N, hijas], !.
replace0([I], Input, _, [flagEres], R) :- nth0(I, Input, X), elizaEres(X, R), !.

replace0([I|_], Input, _, [flagfam, Relacion], R) :-
    nth0(I, Input, Atom),
    familia(Relacion, Atom, Resultado),
    (Resultado == [] -> R = [no, tengo, informacion, sobre, esa, relacion]
    ; respuesta_familia(Relacion, Atom, Resultado, R)), !.

replace0([I|_], Input, _, Resp, R) :-
    nth0(I, Input, Atom),
    nth0(0, Resp, flagLike),
    elizaLikes(Atom, R), !.
replace0([I|_], Input, _, Resp, R) :-
    nth0(I, Input, Atom),
    nth0(0, Resp, flagDo),
    elizaDoes(Atom, R), !.
replace0([I|_], Input, _, Resp, R) :-
    nth0(I, Input, Atom),
    nth0(0, Resp, flagIs),
    elizaIs(Atom, R), !.

replace0([I|Index], Input, N, Resp, R) :-
    length(Index, M), M =:= 0,
    nth0(I, Input, Atom),
    select(N, Resp, Atom, R1),
    append(R1, [], R), !.
replace0([I|Index], Input, N, Resp, R) :-
    length(Index, M), M > 0,
    nth0(I, Input, Atom),
    select(N, Resp, Atom, R1),
    N1 is N + 1,
    replace0(Index, Input, N1, R1, R), !.
