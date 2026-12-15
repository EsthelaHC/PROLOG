# El cargamento fantasma

**Alumno:** Fermín Jiménez Mercado  
**Materia:** Prolog

**Material:** `Juego_4_Cargamento_Fantasma.pdf`

## Primera ronda: hipótesis iniciales

Al comenzar tenía 120 kits recibidos y únicamente 102 registrados en el refugio. La diferencia era de 18 (D01, D05 y D06). Antes de concluir que existió un robo, consideré tres explicaciones:

1. Que se hubieran perdido o sustraído 18 kits durante el transporte.
2. Que los kits se hubieran separado antes de la salida por alguna revisión o cambio de destino, como sugería el testimonio D09.
3. Que existiera un error al comparar el manifiesto provisional con la entrega real (D07, D11).

## Segunda ronda: conciliación de los lotes

Primero conté los kits mediante sus identificadores, no mediante el número de veces que aparecían en los documentos.

| Lote | Recibidos | Entregados al refugio | Retenidos | Identificadores |
|---|---:|---:|---:|---|
| A | 40 | 40 | 0 | A-001 a A-040 |
| B | 35 | 35 | 0 | B-001 a B-035 |
| C | 45 | 27 | 18 | C-001 a C-027 al refugio; C-028 a C-045 retenidos |
| **Total** | **120** | **102** | **18** | **120 identificadores distintos** |

Fuentes: D01–D05, D07, D13–D14, D23, D25–D26 y D31.

El manifiesto del refugio contiene `40 + 35 + 27 = 102` kits. Los 18 restantes pertenecen al lote C: `45 - 28 + 1 = 18` identificadores. Sumé uno porque ambos extremos del intervalo están incluidos.

## Rastreo de los 18 kits

| Fuente | Identificadores | Qué representa |
|---|---|---|
| D13 | C-028 a C-045 | Inspección y separación por embalajes húmedos. |
| D14 | C-028 a C-045 | Autorización Q-18 para la retención. |
| D20–D21 | C-028 a C-045 (Q-18) | Registro de los mismos kits en el estante 4. |
| D25 | C-028 a C-045 | Verificación física final de los mismos kits. |

La tarjeta D30 explica que los 18 IDs se escanearon durante la inspección y nuevamente al colocarlos en el estante. Son 36 apariciones en esos dos eventos, pero solamente 18 kits distintos; hay 18 registros repetidos que no representan kits nuevos.

Apliqué la regla de conciliación de D12:

**Faltante real = recibidos − entregados − retenidos = 120 − 102 − 18 = 0 kits.**

## Corrección de los relojes y cronología

Tomé como referencia D19. Cuando un reloj adelanta, resto sus minutos de diferencia; cuando atrasa, se los sumo. Para los documentos que no indican desfase utilicé la hora registrada como referencia oficial del ejercicio.

| Reloj | Desfase | Corrección |
|---|---:|---|
| Oficial | 0 min | Sin cambio |
| Cámara del almacén | +3 min | Restar 3 |
| Lector de salida | −5 min | Sumar 5 |
| Tableta Q | +6 min | Restar 6 |
| Grabador local | −2 min | Sumar 2 |

| Tarjeta | Evento | Hora observada | Corrección | Hora oficial |
|---|---|---|---|---|
| D14 | Sofía y Nora autorizan Q-18 | 15:57 | 0 | 15:57 |
| D27 | Nora entrega Q-18 a Rita | 16:02 | 0 | 16:02 |
| D28 | Rita firma el acuse | 16:03 | 0 | 16:03 |
| D17 | Sofía entra al almacén | 16:09 | −3 | 16:06 |
| D18 | Escaneo de salida de 102 kits | 16:01 | +5 | 16:06 |
| D21 | Termina la colocación en estante 4 | 16:04 | +2 | 16:06 |
| D20 | Tableta registra los 18 retenidos | 16:14 | −6 | 16:08 |
| D22 | Sale el camión de Luis | 16:10 | 0 | 16:10 |
| D16 | Rita redacta el resumen | 16:13 | 0 | 16:13 |
| D06, D33 | Circula la acusación publicada por Rubén | 16:17 | 0 | 16:17 |
| D25 | Auditor comprueba los 18 kits | 16:25 | 0 | 16:25 |

Los tres eventos de las 16:06 coinciden en el mismo minuto. No puedo determinar su orden exacto sin datos de segundos.

## Tercera ronda: responsabilidades y dictamen

**¿Dónde quedaron los kits?** En el almacén lateral, estante 4, bajo la retención Q-18. Sofía los separó porque sus embalajes estaban húmedos y Nora autorizó la retención junto con ella (D13, D14 y D25).

**¿Quién originó el reporte incorrecto?** Rita redactó el informe usando el manifiesto PLAN, que indicaba un envío previsto de 120, en lugar de SALIDA, que confirmaba 102. Además omitió Q-18, aunque ya lo había recibido y firmado (D11, D16, D27, D28 y D29).

Su declaración de que el registro de retención ocurrió después de que salió el camión (D24) no coincide con los relojes corregidos: la tableta lo registró a las 16:08, el camión salió a las 16:10 y Rita hizo el informe a las 16:13. También tenía el acuse desde las 16:03.

**¿Quién difundió el robo?** Rubén publicó la acusación después de leer el informe de Rita, sin comprobar el almacén ni Q-18 y sin consultar a Luis o Sofía (D06, D33 y D34).

**¿Se puede afirmar que Luis robó los kits?** No. D07, D18 y D23 coinciden en que el cargamento fue de 102 kits y esos 102 llegaron al refugio. D25 y D26 confirman físicamente los otros 18; D32 no ubica al chofer en el estante 4. Esto contradice la hipótesis de un faltante por robo. Tampoco puedo asegurar que Rita o Rubén actuaran con intención de engañar (D35 y D36).

### Comunicado corregido

> Se informa que la colecta reunió 120 kits. De ellos, 102 fueron entregados al Refugio Norte y los 18 restantes se encuentran en el almacén lateral bajo la autorización Q-18 debido a una revisión de embalajes húmedos. El inventario fue conciliado y no presenta faltantes. La acusación de robo surgió de un informe que utilizó el manifiesto provisional y omitió la retención autorizada. No existe evidencia de que el chofer haya robado las donaciones.
