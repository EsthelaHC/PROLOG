# Caso Aurora: ¿Quién inventó el chisme?

**Alumno:** Fermín Jiménez Mercado  
**Materia:** Prolog

**Material:** `CASO_AURORA_SIN_COMPUTADORA_ALUMNOS (1).pdf`

## Primera ronda: planteamiento de hipótesis

Primero comparé el aviso auténtico con lo que se decía sobre las becas. Según las tarjetas 02, 04, 28 y 36, las becas no habían sido canceladas: solamente cambió la fecha de entrega del jueves al viernes, el presupuesto seguía aprobado y el aula 3 se usaría temporalmente como almacén.

Mis dos hipótesis iniciales fueron que Joel había iniciado el chisme a partir de su pregunta de debate, o que Celia había convertido una posibilidad en una afirmación falsa. No podía decidir solamente por el talonario, ya que estaba en una mesa compartida.

## Corrección de los relojes

Utilicé la campana central de las 09:00 como referencia (tarjeta 01).

| Reloj | Hora al sonar la campana | Desfase | Corrección |
|---|---|---:|---|
| BIB (biblioteca) | 09:00 | 0 min | Sin cambio |
| CAF (cafetería) | 08:56 | −4 min | Sumar 4 min |
| PAT (patio) | 09:03 | +3 min | Restar 3 min |
| TAL (taller) | 09:06 | +6 min | Restar 6 min |

## Cronología corregida

| Tarjeta | Hora observada | Hora real | Evento |
|---|---|---|---|
| 02 | BIB 09:05 | 09:05 | Se publica el aviso auténtico. |
| 03 | BIB 09:08 | 09:08 | Alma entra a la oficina. |
| 07 | BIB 09:09 | 09:09 | Celia recibe el talonario rosa. |
| 03–04 | BIB 09:10 | 09:10 | Bruno entra y hace copias del aviso. |
| 05 | BIB 09:11 | 09:11 | Joel escribe una pregunta hipotética. |
| 03 | BIB 09:12 | 09:12 | Celia visita la oficina. |
| 12 | Oficial 09:13–09:15 | 09:13–09:15 | Celia permanece en el taller. |
| 08–09, 26 | TAL 09:20 | 09:14 | Aparece la afirmación V0 en el folio 42; Nerea observa a Celia. |
| 10 | PAT 09:19 | 09:16 | Celia transmite V0 a Fabiola. |
| 07, 12 | TAL 09:23 | 09:17 | Celia devuelve el talonario. |
| 13 | CAF 09:14 | 09:18 | Fabiola transmite V0 a Gael. |
| 06, 12 | Oficial/BIB 09:18 | 09:18 | Termina el intervalo de Joel en biblioteca. |
| 12 | Oficial 09:19 | 09:19 | Diego llega al taller. |
| 14 | TAL 09:26 | 09:20 | Fabiola transmite V0 a Diego. |
| 15 | BIB 09:20 | 09:20 | Gael transmite V0 a Karla. |
| 30 | TAL 09:27 | 09:21 | Diego toma una hoja amarilla. |
| 16, 29 | TAL 09:28 | 09:22 | Diego redacta V1 con la sala VIP. |
| 17 | PAT 09:26 | 09:23 | Diego transmite V1 a Hugo. |
| 18, 31 | CAF 09:20 | 09:24 | Diego transmite V1 a Elisa. |
| 19 | BIB 09:26 | 09:26 | Hugo transmite V2 a Joel. |
| 20 | PAT 09:30 | 09:27 | Elisa transmite V1 a Alma. |
| 21 | TAL 09:35 | 09:29 | Elisa transmite V1 a Bruno. |
| 22 | BIB 09:30 | 09:30 | Elisa transmite V1 a Leo. |
| 24 | TAL 09:36 | 09:30 | Karla transmite V0 a Inés. |
| 23 | CAF 09:27 | 09:31 | Elisa transmite V1 a Mara. |
| 36 | BIB 09:45 | 09:45 | Dirección desmiente oficialmente el rumor. |

## Segunda ronda: versiones del rumor y red de transmisión

Distinguí tres versiones:

- **V0 (Celia):** van a cancelar las becas Aurora (08, 10 y 26).
- **V1 (Diego):** se cancelarán las becas y se destinará el dinero a una sala VIP de docentes (16, 17, 18 y 29).
- **V2 (Hugo):** agrega a V1 que Dirección supuestamente lo confirmó (19 y 32).

La pregunta de Joel de la tarjeta 05 no es V0 porque está formulada como una posibilidad, no como un hecho.

### Matriz de transmisiones

| Emisor | Receptor | Hora real | Versión | Tarjeta |
|---|---|---|---|---|
| Celia | Fabiola | 09:16 | V0 | 10 |
| Fabiola | Gael | 09:18 | V0 | 13 |
| Fabiola | Diego | 09:20 | V0 | 14 |
| Gael | Karla | 09:20 | V0 | 15 |
| Diego | Hugo | 09:23 | V1 | 17 |
| Diego | Elisa | 09:24 | V1 | 18 |
| Hugo | Joel | 09:26 | V2 | 19 |
| Elisa | Alma | 09:27 | V1 | 20 |
| Elisa | Bruno | 09:29 | V1 | 21 |
| Elisa | Leo | 09:30 | V1 | 22 |
| Karla | Inés | 09:30 | V0 | 24 |
| Elisa | Mara | 09:31 | V1 | 23 |

### Dibujo de la red

```text
Celia (V0, 09:14)
  └── V0 09:16 → Fabiola
        ├── V0 09:18 → Gael
        │     └── V0 09:20 → Karla
        │           └── V0 09:30 → Inés
        └── V0 09:20 → Diego (crea V1 a las 09:22)
              ├── V1 09:23 → Hugo (agrega V2)
              │     └── V2 09:26 → Joel
              └── V1 09:24 → Elisa
                    ├── V1 09:27 → Alma
                    ├── V1 09:29 → Bruno
                    ├── V1 09:30 → Leo
                    └── V1 09:31 → Mara
```

No agregué una flecha de Joel a Celia porque no está respaldada por los registros. Los volantes se contabilizan por separado, ya que no se proporcionan sus horas de entrega ni la correspondencia de cada código con los nombres de las conversaciones.

## Tercera ronda: conteo de lectores únicos

Para saber quién difundió más el chisme, conté los códigos diferentes de lectores y no solamente el número de volantes.

| Emisor | Entregas | Lectores distintos | Códigos únicos | Repeticiones internas |
|---|---:|---:|---|---:|
| Elisa (33) | 24 | 18 | 01–18 | 6 |
| Hugo (34) | 8 | 6 | 07, 19–23 | 2 |
| Gael (35) | 5 | 3 | 24–26 | 2 |
| **Total** | **37** | **26 en conjunto** | **01–26** | **10 internas + 1 entre emisores** |

Elisa tuvo 18 lectores únicos y Hugo 6, pero el lector 07 aparece en ambas listas. Gael tuvo 3 lectores que no aparecen en las otras listas.

**Total de lectores únicos = 18 + 6 + 3 − 1 = 26 personas.**

Por lo tanto, Elisa fue quien alcanzó más lectores mediante volantes, aunque no fue quien inventó ni modificó originalmente el mensaje. El cálculo no incluye conversaciones, como aclara la tarjeta 34.

## Matriz de hipótesis y evidencias

| Hipótesis | Evidencias a favor | Evidencias en contra o límites |
|---|---|---|
| Celia inventó V0 | Folio 42 (08), transmisión a Fabiola (10), comparación de escritura (25), testimonio independiente de Nerea (26) y custodia (27). | La hoja carece de firma; el peritaje no es absolutamente concluyente y la mesa era compartida (07, 08, 25). |
| Joel inventó V0 | Escribió una frase sobre cancelar becas (05); Celia lo señaló (11). | Era una pregunta, no una afirmación. Estuvo en biblioteca hasta las 09:18 (06, 12); no se acredita que entregara la hoja. |
| Diego agregó VIP | Recibió V0 (14), redactó el primer borrador VIP (16, 29, 30) y dos receptores confirmaron V1 (17, 18). | El borrador no tiene firma; la atribución se fortalece por la comparación de escritura y los dos testigos (29). |
| Hugo agregó Dirección | Recibió V1 sin confirmación (17), transmitió V2 a Joel (19) y reconoció haberla añadido (32). | No aportó un comunicado auténtico; el aviso original y el desmentido contradicen la afirmación (02, 28, 36). |
| Elisa amplificó más | Reconoció a Diego como fuente (31), transmitió V1 a cuatro personas (20–23) y sus listas muestran 18 lectores frente a 6 y 3 (33–35). | Las listas solo miden volantes, no todas las conversaciones. No prueban autoría de V0 ni de V1. |

### Sospechas descartadas con la cronología

Celia declaró que Joel le había entregado una hoja afirmando la cancelación en el taller a las 09:12 oficiales (11). Sin embargo, Joel permaneció en biblioteca de 09:09 a 09:18 y Celia estuvo en el taller a partir de las 09:13 (06 y 12). La declaración no coincide con los registros de ubicación.

Además, la marca TAL 09:20 del folio rosa corresponde a las 09:14 reales, cinco minutos antes de que Diego llegara al taller (12). Esto descarta que Diego hubiera redactado allí el folio original en el momento registrado. También se aclara que CAF 09:14 equivale a 09:18, por lo que Fabiola habló con Gael después de recibir V0 de Celia a las 09:16 y no antes.

## Veredicto

1. La primera afirmación falsa fue la cancelación de las becas Aurora. Atribuyo su creación a Celia por la coincidencia de escritura, el testimonio de Nerea, el control del talonario y la transmisión posterior a Fabiola.
2. Diego agregó la sala VIP y Hugo añadió la supuesta confirmación de Dirección. Ambos cambios están respaldados por la cronología, los testimonios y los documentos del expediente.
3. Elisa fue quien más difundió el mensaje mediante volantes, con 18 lectores únicos; en conjunto hubo 26. Difundir una versión no significa haberla inventado.

Mi confianza en la conclusión es alta (aproximadamente 95 %, como valoración personal, no como probabilidad estadística). La principal limitación es que el folio original no está firmado y la comparación de escritura no ofrece certeza absoluta. No puedo afirmar que no existieran otras conversaciones sin registrar ni calcular el alcance de esas conversaciones. Las evidencias sí respaldan las atribuciones anteriores dentro del expediente.
