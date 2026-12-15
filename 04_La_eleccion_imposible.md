# La elección imposible

**Alumno:** Fermín Jiménez Mercado  
**Materia:** Prolog

**Material:** `ELECCION_ALUMNOS_IMPRIMIBLE.pdf`

## Primera ronda: recuento de las actas

Primero sumé los votos de cada una de las cinco mesas para comprobar si el total anunciado coincidía con las boletas extraídas de las urnas. Conservé los votos blancos y nulos por separado.

| Mesa (tarjeta) | Lucía | Mateo | Blancos | Nulos | Total |
|---|---:|---:|---:|---:|---:|
| Mesa 1 (E02) | 28 | 22 | 2 | 1 | 53 |
| Mesa 2 (E03) | 20 | 27 | 1 | 2 | 50 |
| Mesa 3 (E04) | 31 | 24 | 2 | 1 | 58 |
| Mesa 4 (E05) | 19 | 25 | 1 | 1 | 46 |
| Mesa 5 (E06) | 25 | 21 | 1 | 2 | 49 |
| **Total** | **123** | **119** | **7** | **7** | **256** |

Realicé las siguientes operaciones:

- Lucía: `28 + 20 + 31 + 19 + 25 = 123`.
- Mateo: `22 + 27 + 24 + 25 + 21 = 119`.
- Votos para candidatos: `123 + 119 = 242`.
- Total de boletas: `242 + 7 + 7 = 256`.
- Margen correcto: `123 − 119 = 4` votos a favor de Lucía.

El total de 256 coincide con el control de asistencia y las boletas extraídas de las urnas (E09, E35). De los 284 inscritos (E01), 28 no votaron.

## Diferencia entre el resultado correcto y el publicado

| Fuente | Lucía | Mateo | Blancos | Nulos | Total | Diferencia respecto a las urnas |
|---|---:|---:|---:|---:|---:|---:|
| Cinco actas (E02–E06) | 123 | 119 | 7 | 7 | 256 | 0 |
| Control físico (E09, E35) | — | — | — | — | 256 | 0 |
| Tablero (E07–E08) | 123 | 141 | 7 | 7 | 278 | +22 |

El tablero anunció a Mateo como ganador por `141 − 123 = 18` votos. Sin embargo, su resultado se obtuvo sumando los 22 votos del ajuste A17 a los 119 que ya tenía. La diferencia entre el tablero y las boletas físicas es `278 − 256 = 22`.

## Segunda ronda: comprobación de los folios

Revisé los intervalos de folios de las cinco mesas (E13 y E14):

| Mesa | Intervalo numérico | Cantidad |
|---|---|---:|
| 1 | 001–053 | 53 |
| 2 | 054–103 | 50 |
| 3 | 104–161 | 58 |
| 4 | 162–207 | 46 |
| 5 | 208–256 | 49 |

Los intervalos son consecutivos, sin saltos ni folios nuevos. A17 enumera exactamente los folios M1-029 a M1-050, correspondientes a los votos originales de Mateo de la Mesa 1 (E13 y E15).

La cantidad de folios repetidos es `50 − 29 + 1 = 22`. El ajuste no representa 22 boletas recuperadas, sino que contabiliza por segunda vez esas mismas boletas. Además, A17 no presenta las dos firmas independientes ni comprobación física exigidas por E01 (E16 y E27).

E29, E30, E32 y E35 confirman que los votos ya estaban incluidos en el acta original y que no existía un sobre adicional. Por esta razón el ajuste debe invalidarse y el resultado correcto es el de las cinco actas.

## Corrección de los relojes y cronología

De acuerdo con E19, la impresora P atrasa cuatro minutos, la terminal T adelanta siete y la cámara C adelanta cuatro. A las horas de la impresora les sumé cuatro minutos, y a las de la terminal y cámara les resté sus adelantos. Las horas sin desfase indicado se tomaron como oficiales del expediente.

| Tarjeta | Evento | Hora observada | Corrección | Hora oficial |
|---|---|---|---|---|
| E02 | Elisa firma el acta de Mesa 1 | 11:05 | 0 | 11:05 |
| E32 | Se escanea el acta original | 11:06 | 0 | 11:06 |
| E31 | P-43: R7 imprime copia del acta | 11:05 (P) | +4 | 11:09 |
| E20, E23 | Tomás sale del área de captura | 11:13 | 0 | 11:13 |
| E17, E28 | P-44: R7 imprime A17 | 11:10 (P) | +4 | 11:14 |
| E25 | Rebeca aparece con la hoja A17 | 11:18 (C) | −4 | 11:14 |
| E20 | Julia entra al área de terminal | 11:16 | 0 | 11:16 |
| E22, E27 | A17 llega a la bandeja de incidencias | 11:18 | 0 | 11:18 |
| E18 | Se captura el ajuste en T | 11:27 (T) | −7 | 11:20 |
| E26 | Cámara ubica a Julia en T | 11:24 (C) | −4 | 11:20 |
| E07 | Tablero publica el resultado | 11:22 | 0 | 11:22 |
| E12 | Circula el rumor de los 22 votos olvidados | 11:23 | 0 | 11:23 |
| E21 | Rebeca declara que no usó impresoras después de las 11:00 | 11:30 | 0 | 11:30 |

El orden de los cuatro eventos principales es: **P-43 (11:09) → P-44 (11:14) → llegada de A17 (11:18) → captura en T (11:20).**

## Tercera ronda: responsabilidades

**Rebeca: envío, impresión y entrega de A17.** La credencial R7, que le pertenece, imprimió primero una copia del acta y después A17 (E17, E24, E28 y E31). La credencial por sí sola no demuestra quién la utilizó, pero la cámara la ubica con la hoja A17 a las 11:14 (E25), su acceso coincide con la hora (E20) y Martín declara que la vio dejar un documento poco antes de las 11:18 (E33). Estas evidencias respaldan atribuirle el envío, la impresión y la entrega del ajuste. Su declaración de que no usó las impresoras después de las 11:00 (E21) queda contradicha por la evidencia. No puedo asegurar que ella haya redactado personalmente el archivo digital ni cuál fue su intención.

**Julia: captura del ajuste.** Ella reconoció haber transcrito la hoja sin verificar sus folios (E22). La cámara la ubica frente a la terminal a las 11:20, la misma hora de la modificación (E18, E26); además tenía acceso en ese intervalo (E20). La sesión C1 era compartida, pero su declaración y la cámara permiten atribuirle la transcripción. No hay prueba de que haya creado A17.

**Tomás: captura inicial.** Declaró haber capturado las actas entre las 11:06 y las 11:12; salió a las 11:13, antes de la impresión y de la captura de A17 (E20, E23 y E17). No hay evidencia que lo relacione con la captura del ajuste posterior.

**Mateo: beneficiario del resultado incorrecto.** Los 22 votos repetidos favorecían a Mateo, pero E34 lo ubica en una asamblea de 11:05 a 11:25 y señala que no hay evidencia de que conociera o autorizara A17. No puedo concluir que participó en el incidente por el simple hecho de haberse beneficiado (E07, E34 y E36).

## Dos medidas de control

1. Verificar los folios de cada ajuste contra la lista de boletas ya contabilizadas y comprobar el total contra el inventario físico de las urnas. Si un folio está repetido, el ajuste debe rechazarse.
2. Exigir dos firmas independientes y la comprobación física antes de capturar cualquier ajuste, con credenciales individuales y registro de quién realizó la autorización y la captura. Así no se aceptaría un documento con una simple inicial y un sello impreso.

## Dictamen final

El resultado correcto es Lucía con 123 votos frente a Mateo con 119, por una diferencia de cuatro votos. Las cinco actas suman 256 boletas y coinciden con el recuento físico. El ajuste A17 agregó 22 folios que ya se habían contabilizado, por lo que el tablero mostró un resultado incorrecto de 278 boletas.

La evidencia vincula a Rebeca con el envío e impresión de A17 y a Julia con su transcripción. Mateo resultó beneficiado, pero no se ha demostrado su participación. Tampoco se puede asegurar quién redactó personalmente el documento digital o si las acciones de las personas involucradas tuvieron una intención deliberada de alterar la elección.
