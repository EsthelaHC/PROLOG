% ================================================================
% ELIZA - Chatbot en Prolog (SWI-Prolog)
%
% Para iniciar: 
  ?- consult("eliza.p"). 
  ?- eliza.
% Para salir:    adios, salir o fin.
%.
% ================================================================

:- use_module(library(readutil)).

% ------------ Conversacion principal ------------
eliza :-
    writeln('Hola, soy Eliza, tu chatbot.'),
    writeln('Escribe una frase o pregunta.'),
    writeln('Escribe "adios" para terminar.'),
    conversacion.

conversacion :-
    read_line_to_string(user_input, Texto),
    ( Texto == end_of_file ->
        writeln('Eliza: Adios, espero haberte ayudado.')
    ; normalizar_entrada(Texto, Entrada),
      ( Entrada == [] ->
          writeln('Eliza: Escribe algo para que podamos conversar.'),
          conversacion
      ; despedida(Entrada) ->
          writeln('Eliza: Adios, espero haberte ayudado.')
      ; responder(Entrada, Respuesta),
        write('Eliza: '),
        imprimir_respuesta(Respuesta), nl,
        conversacion
      )
    ).

despedida([adios]).
despedida([salir]).
despedida([fin]).
despedida([hasta, luego]).

% Convierte todo a minusculas, elimina acentos para comparar
% y separa palabras, ignorando signos de puntuacion.
normalizar_entrada(Texto, Palabras) :-
    string_lower(Texto, Minusculas),
    string_chars(Minusculas, Caracteres),
    maplist(quitar_acento, Caracteres, SinAcentos),
    string_chars(Limpio, SinAcentos),
    split_string(Limpio, " \t\r\n,.;:!?¿¡()\"", " \t\r\n,.;:!?¿¡()\"", Partes),
    maplist(atom_string, Palabras, Partes).

quitar_acento('á', 'a') :- !.
quitar_acento('é', 'e') :- !.
quitar_acento('í', 'i') :- !.
quitar_acento('ó', 'o') :- !.
quitar_acento('ú', 'u') :- !.
quitar_acento('ü', 'u') :- !.
quitar_acento(C, C).

% Busca el primer template que coincide. El fallback esta al final.
responder(Entrada, Respuesta) :-
    template(Patron, Modelo, Indices),
    coincide(Patron, Entrada, Indices, Capturas),
    construir_respuesta(Modelo, Capturas, Respuesta),
    !.

% Coincidencia COMPLETA de la entrada

coincide(Patron, _, [], []) :-
    var(Patron), !.       % Plantilla generica de ultimo recurso.
coincide(Patron, Entrada, Indices, Capturas) :-
    coincidir_nodos(Patron, Entrada, 0, Pares),
    maplist(buscar_captura(Pares), Indices, Capturas).

coincidir_nodos([], [], _, []).
coincidir_nodos([s(_)|Patron], Entrada, Pos, [Pos-Captura|Pares]) :-
    append(Captura, Resto, Entrada),
    Captura = [_|_],
    Pos1 is Pos + 1,
    coincidir_nodos(Patron, Resto, Pos1, Pares).
coincidir_nodos([Palabra|Patron], [Actual|Entrada], Pos, Pares) :-
    (atom(Palabra) -> Palabra == Actual ; var(Palabra)),
    Pos1 is Pos + 1,
    coincidir_nodos(Patron, Entrada, Pos1, Pares).

buscar_captura(Pares, Indice, Captura) :-
    memberchk(Indice-Captura, Pares).

% Los flags activan respuestas basadas en hechos (likes/1, etc.).
construir_respuesta([flagLike, Articulo], [Tema|_], Respuesta) :- !,
    atomic_list_concat(Tema, ' ', Concepto),
    elizaLikes(Concepto, Articulo, Respuesta).
construir_respuesta([flagDo], [Actividad|_], Respuesta) :- !,
    atomic_list_concat(Actividad, ' ', Concepto),
    elizaDoes(Concepto, Respuesta).
construir_respuesta([flagIs], [Adjetivo|_], Respuesta) :- !,
    atomic_list_concat(Adjetivo, ' ', Concepto),
    elizaIs(Concepto, Respuesta).
construir_respuesta(Modelo, Capturas, Respuesta) :-
    reemplazar_capturas(Modelo, Capturas, Respuesta).

% Reemplaza 0, 1, ... por todas las palabras de cada captura.
reemplazar_capturas([], _, []).
reemplazar_capturas([Elemento|Resto], Capturas, Salida) :-
    ( integer(Elemento) ->
        nth0(Elemento, Capturas, Frase)
    ; Frase = [Elemento]
    ),
    append(Frase, Continuacion, Salida),
    reemplazar_capturas(Resto, Capturas, Continuacion).

% Muestra la respuesta sin espacios antes de , . ? !
imprimir_respuesta([]).
imprimir_respuesta([Primera|Resto]) :-
    write(Primera),
    imprimir_resto(Primera, Resto).

imprimir_resto(_, []).
imprimir_resto(Anterior, [Actual|Resto]) :-
    ( memberchk(Actual, [',', '.', '?', '!', ':', ';']) -> true
    ; memberchk(Anterior, ['¿', '¡']) -> true
    ; write(' ')
    ),
    write(Actual),
    imprimir_resto(Actual, Resto).

% ------------ Templates originales ------------

template([hola, mi, nombre, es, s(_)],
         [hola, 0, ',', '¿', como, estas, '?'], [4]).
template([buendia, mi, nombre, es, s(_)],
         [buen, dia, 0, ',', '¿', como, estas, '?'], [4]).
template([hola], [hola, ',', '¿', como, estas, '?'], []).
template([buendia], [buen, dia, ',', '¿', como, estas, '?'], []).
template([hola, s(_)], [hola, ',', cuentame, mas, '.'], [1]).
template([buendia, s(_)], [buen, dia, ',', cuentame, mas, '.'], [1]).

template([yo, s(_), yo, soy, s(_)],
         ['¿', por, que, 0, eres, 1, '?'], [1, 4]).
template([yo, s(_), tu],
         ['¿', por, que, 0, a, eliza, '?'], [1]).
template([yo, soy, s(_)],
         ['¿', por, que, crees, que, eres, 0, '?'], [2]).

template([como, te, llamas], [me, llamo, eliza, '.'], []).
template([me, gusta, s(_)],
         ['¿', por, que, te, gusta, 0, '?'], [2]).

template([te, gustan, las, s(_)], [flagLike, las], [3]).
template([te, gustan, los, s(_)], [flagLike, los], [3]).
template([tu, haces, s(_)], [flagDo], [2]).
template([tu, eres, s(_)], [flagIs], [2]).
template([que, eres, tu],
         [soy, un, chatbot, hecho, en, prolog, '.'], []).
template([eres, s(_)], [flagIs], [1]).

template([como, estas, tu],
         [estoy, bien, ',', gracias, por, preguntar, '.'], []).
template([como, estas],
         [estoy, bien, ',', gracias, por, preguntar, '.'], []).
template([yo, pienso, que, s(_)],
         [es, interesante, que, pienses, que, 0, '.'], [3]).
template([porque, s(_)],
         ['¿', crees, que, esa, es, la, razon, principal, '?'], [1]).

template([i, have, s(_), with, s(_)],
         [you, could, discuss, 0, with, your, 1, '.'], [2, 4]).
template([i, s(_)],
         [i, can, recommend, a, book, about, that, issue, '.'], [1]).
template([please, s(_)],
         [sorry, ',', i, am, just, a, chatbot, '.'], [1]).
template([tell, me, a, s(_)],
         [sorry, ',', i, am, not, good, at, that, '.'], [3]).

% ------------ 20 TEMPLATES NUEVOS ------------
% 01. Estados de animo.
template([me, siento, s(_)],
         ['¿', desde, cuando, te, sientes, 0, '?'], [2]).
% 02. Estado actual.
template([estoy, s(_)],
         ['¿', que, crees, que, te, hace, estar, 0, '?'], [1]).
% 03. Miedos.
template([tengo, miedo, de, s(_)],
         ['¿', que, es, lo, que, mas, te, asusta, de, 0, '?'], [3]).
% 04. Preocupaciones.
template([me, preocupa, s(_)],
         ['¿', por, que, te, preocupa, 0, '?'], [2]).
% 05. Molestias.
template([me, molesta, s(_)],
         ['¿', que, sucede, cuando, te, molesta, 0, '?'], [2]).
% 06. Deseos.
template([quiero, s(_)],
         ['¿', que, cambiaria, si, consiguieras, 0, '?'], [1]).
% 07. Necesidades.
template([necesito, s(_)],
         ['¿', por, que, necesitas, 0, '?'], [1]).
% 08. Dificultades.
template([no, puedo, s(_)],
         ['¿', que, te, impide, 0, '?'], [2]).
% 09. Negaciones de deseos.
template([no, quiero, s(_)],
         ['¿', por, que, no, quieres, 0, '?'], [2]).
% 10. Familia.
template([mi, familia, s(_)],
         ['¿', como, te, hace, sentir, que, tu, familia, 0, '?'], [2]).
% 11. Madre.
template([mi, madre, s(_)],
         ['¿', podrias, contarme, mas, sobre, tu, madre, y, 0, '?'], [2]).
% 12. Padre.
template([mi, padre, s(_)],
         ['¿', como, te, afecta, que, tu, padre, 0, '?'], [2]).
% 13. Amigo.
template([mi, amigo, s(_)],
         ['¿', que, piensas, de, que, tu, amigo, 0, '?'], [2]).
% 14. Amiga.
template([mi, amiga, s(_)],
         ['¿', que, sientes, cuando, tu, amiga, 0, '?'], [2]).
% 15. Suenos.
template([sueno, con, s(_)],
         ['¿', que, significado, tiene, para, ti, sonar, con, 0, '?'], [2]).
% 16. Aversiones.
template([odio, s(_)],
         ['¿', desde, cuando, sientes, eso, hacia, 0, '?'], [1]).
% 17. Algo que no te gusta.
template([no, me, gusta, s(_)],
         ['¿', que, es, lo, que, no, te, gusta, de, 0, '?'], [3]).
% 18. Agradecimientos.
template([gracias],
         [de, nada, ',', '¿', quieres, hablar, de, algo, mas, '?'], []).

% 19. Opiniones.
template([creo, que, s(_)],
         ['¿', que, te, hace, pensar, que, 0, '?'], [2]).
% 20. Cosas que nos gustaria hacer.
template([me, gustaria, s(_)],
         ['¿', que, podrias, hacer, para, lograr, 0, '?'], [2]).

% ------------ Respuesta de ultimo recurso ------------
template(_, [cuentame, un, poco, mas, sobre, eso, '.'], []).

% ------------ Hechos de Eliza ------------
likes(apples).
likes(ponies).
likes(zombies).
likes(manzanas).
likes(computadoras).
likes(carros).   
likes(libros).
likes(musica).

% Compatibilidad con actividades en ingles 
does(study).
does(cook).
does(work).
does(estudiar).
does(cocinar).
does(trabajar).

is0(dumb).
is0(weird).
is0(nice).
is0(fine).
is0(happy).
is0(redundant).
is0(amable).
is0(feliz).
is0(virtual).

elizaLikes(X, Articulo, Respuesta) :-
    ( likes(X) ->
        Respuesta = [si, ',', me, gustan, Articulo, X, '.']
    ; Respuesta = [no, especialmente, ',', pero, dime, por, que, preguntas, por, Articulo, X, '.']
    ).

elizaDoes(X, Respuesta) :-
    ( does(X) ->
        Respuesta = [si, ',', puedo, X, en, nuestra, conversacion, '.']
    ; Respuesta = [no, ',', no, suelo, X, '.']
    ).

elizaIs(X, Respuesta) :-
    ( is0(X) ->
        Respuesta = [si, ',', podria, describirme, como, X, '.']
    ; Respuesta = [no, creo, que, sea, X, '.']
    ).

