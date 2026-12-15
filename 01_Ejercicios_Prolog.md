# Ejercicios de Prolog

**Alumno:** Fermín Jiménez Mercado  
**Materia:** Prolog

**Material:** `actividad.txt`

## 1.1. Enfermedades, síntomas y fármacos (ejercicio 1)

Para resolver este ejercicio primero separé el conocimiento directo del conocimiento inferido. El directo son los datos que ya conocemos, como las enfermedades de las personas, sus síntomas y los fármacos que suprimen ciertos síntomas. Los representé con hechos en Prolog. Después utilicé reglas para relacionar los hechos y obtener respuestas que no estaban escritas directamente.

El programa está en el archivo [enfermedades.pl](enfermedades.pl).

Utilicé los siguientes predicados:

- `padece(Persona, Enfermedad)`: indica qué enfermedad padece una persona.
- `sintoma(Sintoma, Enfermedad)`: relaciona un síntoma con una enfermedad.
- `suprime(Farmaco, Sintoma)`: indica qué síntoma suprime un fármaco.
- `tiene_sintoma(Persona, Sintoma)`: obtiene los síntomas a partir de las enfermedades de una persona.
- `alivia(Farmaco, Enfermedad)`: relaciona un fármaco con una enfermedad por medio de un síntoma.
- `debe_tomar(Persona, Farmaco)`: aplica la regla de recomendación del ejercicio.
- `comparte_sintoma(Persona1, Persona2, Sintoma)`: verifica qué síntoma tienen en común dos personas distintas.

### Consultas y respuestas esperadas

| Pregunta | Consulta en Prolog | Resultado |
|---|---|---|
| 1. ¿Qué dolencia tiene Pedro? | `padece(pedro, E).` | Gripe y hepatitis. |
| 1. ¿Y María? | `padece(maria, E).` | Gripe. |
| 2. ¿Quién padece gripe? | `padece(P, gripe).` | Pedro y María. |
| 3. ¿Qué síntomas tiene Pedro? | `tiene_sintoma(pedro, S).` | Fiebre y cansancio. |
| 4. ¿Quién padece diarrea? | `tiene_sintoma(P, diarrea).` | Carlos. |
| 5. ¿Quién está cansado? | `tiene_sintoma(P, cansancio).` | Pedro, Juan y María. |
| 6. ¿Hay algún fármaco que alivie a Pedro? | `debe_tomar(pedro, F).` | Aspirina. |
| 7. ¿Hay algún síntoma que compartan Juan y María? | `comparte_sintoma(juan, maria, S).` | Cansancio. |

### Cómo obtuve los resultados

Por ejemplo, para saber qué síntomas tiene Pedro, Prolog busca primero las enfermedades que padece. Encuentra gripe y, al hacer backtracking, también encuentra hepatitis. Después busca los síntomas de cada enfermedad. La gripe produce fiebre y cansancio, mientras que la hepatitis produce cansancio según los hechos del ejercicio.

El cansancio puede aparecer dos veces como respuesta porque existen dos caminos para llegar a ese mismo resultado. No significa que sea un síntoma diferente. Para ver los resultados sin repetirlos también puedo utilizar:

```prolog
?- setof(S, tiene_sintoma(pedro, S), Sintomas).
Sintomas = [cansancio, fiebre].

?- setof(P, tiene_sintoma(P, cansancio), Personas).
Personas = [juan, maria, pedro].
```

En el caso de los fármacos, la aspirina suprime la fiebre, que es un síntoma de la gripe. Como Pedro padece gripe, se cumple la regla `debe_tomar(pedro, aspirina)`. No encontré en la base un fármaco que alivie la hepatitis. Estas respuestas son únicamente inferencias de los datos proporcionados por el ejercicio, no recomendaciones médicas reales.

## 1.2. Nobles y rufianes (ejercicio 8)

Para este ejercicio seguí el mismo procedimiento. Primero representé con hechos quiénes son nobles, plebeyos, rufianes, damas y quién es hermosa. Después agregué dos reglas para el predicado `desea`: una para los plebeyos, que desean a cualquier dama, y otra para los nobles, que solamente desean a las damas hermosas.

Finalmente agregué la regla `rapta`, que requiere que la persona sea un rufián y que desee a la otra persona.

El programa está en el archivo [nobles_y_rufianes.pl](nobles_y_rufianes.pl).

### Consultas y respuestas esperadas

| Pregunta | Consulta en Prolog | Resultado |
|---|---|---|
| 1. ¿Qué noble es un rufián? | `noble(X), rufian(X).` | Bertoldo. |
| 2. ¿Quién es susceptible de ser raptada por Romeo? | `rapta(romeo, X).` | `false`: ninguna según la base de conocimiento. |
| 3. ¿Quién puede raptar a Julieta? | `rapta(X, julieta).` | Bertoldo y Bartolo. |
| 4. ¿Quién rapta a quién? | `rapta(X, Y).` | Bertoldo a Julieta; Bartolo a Gertrudis y Julieta. |
| 5. ¿A quién desea Bartolo? | `desea(bartolo, X).` | Gertrudis y Julieta. |
| 6. ¿Y Romeo? | `desea(romeo, X).` | Julieta. |
| 7. ¿Cuál hermosa dama es deseada por Bartolo? | `desea(bartolo, X), hermosa(X).` | Julieta. |

### Cómo obtuve los resultados

Bartolo es plebeyo, por lo que la primera regla de `desea` permite que desee a Gertrudis y Julieta. Además es rufián, por lo que ambas satisfacen la regla `rapta` para Bartolo.

Bertoldo es noble y rufián. Como la única dama hermosa de la base es Julieta, solamente ella satisface las condiciones para Bertoldo.

Romeo también desea a Julieta porque es noble, pero no existe un hecho que indique que Romeo es rufián. Por eso la consulta `rapta(romeo, X)` falla. Entendí que desear a alguien no es suficiente para que se cumpla la regla de rapto.

## Cómo ejecutar los programas

Desde la terminal, en la carpeta donde se encuentren los archivos:

```bash
swipl enfermedades.pl
```

Después puedo introducir las consultas de la primera tabla. Si Prolog encuentra una respuesta y quiero buscar otra, presiono `;` para continuar el backtracking. Para salir escribo `halt.`.

El segundo programa se ejecuta de la misma manera:

```bash
swipl nobles_y_rufianes.pl
```
