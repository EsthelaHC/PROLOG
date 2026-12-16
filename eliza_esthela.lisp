;;;; ELIZA - Esthela Herrera Camarena
;;;; Common Lisp / GNU CLISP
;;;; Motor basado en eliza.lsp de los apuntes del profesor.

(defun eliza--space-p (c)
  "Devuelve T si c es un separador de espacio/linea/tab."
  (or (char= c #\Space) (char= c #\Tab) (char= c #\Newline) (char= c #\Return)))

(defparameter *eliza-punct-chars* ".,;:()?!¿¡\"'")

(defun clean-and-tokenize (line)
  "Convierte LINE a minúsculas, sustituye puntuación por espacios y la divide en tokens."
  (when line
    (let* ((lower (string-downcase line))
           (clean-str
            (with-output-to-string (out)
              (loop for c across lower do
                    (if (find c *eliza-punct-chars* :test #'char-equal)
                        (write-char #\Space out)
                        (write-char c out))))))
      (let ((tokens '())
            (cur ""))
        (loop for c across clean-str do
             (if (eliza--space-p c)
                 (when (> (length cur) 0)
                   (push cur tokens)
                   (setf cur ""))
                 (setf cur (concatenate 'string cur (string c)))))
        (when (> (length cur) 0) (push cur tokens))
        (nreverse tokens)))))

;;; Plantillas: (estimulo respuesta indices)
(defparameter *templates*
  '(
    ((hola (s) como estas soy (s)) ("hola" 1 "como estas tu yo soy" 0 "como estas tu?") (1 5))
    ((hola (s) soy (s)) ("hola" 1 "mi nombre es" 0 "en que te puedo ayudar") (1 3))
    ((hola mi nombre es (s)) ("Hola" 0 "Como" "estas" "tu" "?") (4))
    ((buendia mi nombre es (s)) ("Buen" "dia" 0 "Como" "estas" "?") (4))
    ((hola (s) yo soy (s)) ("hola" 1 "yo" "soy" 0 "?") (1 4))
    ((yo (s) tu) ("por" "que" 0 "yo" "?") (1))
    ((yo soy (s)) ("por" "que" "eres" "tu" 0 "?") (2))
    ((te gustan las (s)) (flagLike) (3))
    ((te gustan los (s)) (flagLike) (3))
    ((tu puedes (s)) (flagDo) (2))
    ((tu eres (s)) (flagEres) (2))
    ((que eres tu (s)) (flagIs) (3))
    ((eres (s)) (flagEres) (1))
    ((como estas tu) ("yo" "estoy" "bien" "," "gracias" "por" "preguntar" ".") ())
    ((yo pienso que) ("bueno" "esa" "es" "tu" "opinion") ())
    ((porque) ("esa" "no" "es" "una" "buena" "razon" ".") ())
    ((i have (s) with (s)) ("You" "have" "to" "deal" "with" "your" 0 "and" "your" 1 "in" "a" "mature" "way" ".") (2 4))
    ((i (s)) ("i" "can" "recommend" "you" "a" "book" "about" "that" "issue") ())
    ((please (s)) ("No" "i" "can" "not" "help" "," "i" "am" "just" "a" "machine") ())
    ((tell me a (s)) ("No" "i" "can" "not" "," "i" "am" "bad" "at" "that") ())
    ((buendia) ("Buen" "dia" "Como" "estas" "tu" "?") ())
    ((hola) ("Hola" "Como" "estas" "tu" "?") ())
    ((hey) ("hola" "," "que" "gusto" "saludarte" ".") ())
    ((holi) ("holi" "," "como" "va" "tu" "dia" "?") ())
    ((que onda) ("todo" "bien" "," "y" "tu" "?") ())
    ((mucho gusto) ("el" "gusto" "es" "mio" ".") ())
    ((como te va) ("muy" "bien" "," "gracias" "por" "preguntar" ".") ())
    ((tengo examen de (s)) ("ya" "estudiaste" "para" 0 "?") (3))
    ((se me dificulta (s)) ("que" "parte" "de" 0 "se" "te" "dificulta" "?") (3))
    ((estoy aprendiendo (s)) ("que" "es" "lo" "mas" "interesante" "de" 0 "?") (2))
    ((termine mi tarea de (s)) ("fue" "dificil" "la" "tarea" "de" 0 "?") (4))
    ((necesito practicar (s)) ("como" "piensas" "practicar" 0 "?") (2))
    ((adoro (s)) ("que" "es" "lo" "que" "mas" "te" "gusta" "de" 0 "?") (1))
    ((me interesa (s)) ("como" "comenzo" "tu" "interes" "por" 0 "?") (2))
    ((mi serie favorita es (s)) ("que" "personaje" "te" "gusta" "de" 0 "?") (4))
    ((escucho musica de (s)) ("cual" "es" "tu" "cancion" "favorita" "de" 0 "?") (3))
    ((quisiera aprender (s)) ("que" "te" "gustaria" "hacer" "primero" "para" "aprender" 0 "?") (2))
    ((quiero visitar (s)) ("por" "que" "quieres" "visitar" 0 "?") (2))
    ((voy a preparar (s)) ("para" "quien" "vas" "a" "preparar" 0 "?") (3))
    ((me emociona (s)) ("que" "es" "lo" "mejor" "de" 0 "?") (2))
    ((me preocupa (s)) ("por" "que" "te" "preocupa" 0 "?") (2))
    ((tengo miedo de (s)) ("desde" "cuando" "tienes" "miedo" "de" 0 "?") (3))
    ((eliza quien es la madre de (s)) (flagfam madre) (6))
    ((eliza quienes son las hermanas de (s)) (flagfam hermanas) (6))
    ((eliza quienes son los hermanos de (s)) (flagfam hermanos) (6))
    ((eliza quienes son las hijas de (s)) (flagfam hijas) (6))
    ((eliza quienes son los hijos de (s)) (flagfam hijos) (6))
    ((eliza quien es el padre de (s)) (flagfam padre) (6))
    ((eliza cuantas hijas tiene (s)) (flagcuenta) (4))
    ((eliza (s) es madre de (s)) (flagrel madre) (1 5))
    ((eliza (s) es padre de (s)) (flagrel padre) (1 5))
    ((eliza (s) es hermana de (s)) (flagrel hermana) (1 5))
    ((eliza mostrar familia) (flagmostrar) ())
    ((eliza akinator) (flagakinator) ())
    ((eliza jugar akinator) (flagakinator) ())
    ((eliza revisar sintomas) (flagmed) ())
    ((eliza tengo sintomas) (flagmed) ())
    ((eliza diagnostico) (flagmed) ())
    ((eliza que es hepatitis a) (flagmedinfo informacion hepatitis_a) ())
    ((eliza cuidados de hepatitis a) (flagmedinfo cuidado hepatitis_a) ())
    ((eliza sintomas de hepatitis a) (flagmedinfo sintomas hepatitis_a) ())
    ((eliza especialista de hepatitis a) (flagmedinfo especialistas hepatitis_a) ())
    ((eliza que es (s)) (flagmedinfo informacion) (3))
    ((eliza cuidados de (s)) (flagmedinfo cuidado) (3))
    ((eliza sintomas de (s)) (flagmedinfo sintomas) (3))
    ((eliza especialista de (s)) (flagmedinfo especialistas) (3))
    ((eliza especialista para (s)) (flagmedinfo especialistas_sintoma) (3))
    ((eliza enfermedades) (flagenfermedades) ())
    (nil ("Por favor, explica un poco mas.") nil)))

(defun element-match-p (templ-el token)
  "Coincidencia de un elemento con token."
  (cond
    ((null templ-el) t)
    ((and (consp templ-el)
          (symbolp (first templ-el))
          (eq (first templ-el) 's))
     (not (null token)))   ;; wildcard s => un token
    ((symbolp templ-el)
     (and token (string-equal (symbol-name templ-el) token)))
    (t nil)))

(defun match-template (stim input)
  "Devuelve T si stim coincide con input."
  (labels ((rec (slist ilist)
             (cond
               ((null slist) t)
               ((null ilist) nil)
               (t
                (let ((se (first slist))
                      (it (first ilist)))
                  (if (element-match-p se it)
                      (rec (rest slist) (rest ilist))
                      nil))))))
    (rec stim input)))


(defun get-token-at (input pos)
  (if (and input (>= pos 0) (< pos (length input)))
      (nth pos input)
      ""))

(defun build-response-from-resp (resp indices input)
  "Sustituye enteros por tokens según índices."
  (mapcan
   (lambda (e)
     (cond
       ((integerp e)
        (let ((idx (and indices (nth e indices))))
          (list (get-token-at input (or idx -1)))))
       ((symbolp e) (list (string-downcase (symbol-name e))))
       ((stringp e) (list e))
       (t (list (princ-to-string e)))))
   resp))



;;; Gustos, capacidades e identidad
(defparameter *likes* '(apples ponies zombies manzanas computadoras carros))
(defparameter *does* '(study cook work))
(defparameter *is0* '(dumb weird nice fine happy redundant))
(defparameter *eres* '(chatbot maquina))

(defun eliza-likes (x)
  (if (member x *likes* :test #'string-equal)
      (list "si me gustan" x)
      (list "no me gustan" x)))

(defun eliza-does (x)
  (if (member x *does* :test #'string-equal)
      (list "si puedo" x)
      (list "no puedo" x)))

(defun eliza-is (x)
  (if (member x *is0* :test #'string-equal)
      (list "si soy" x)
      (list "no soy" x)))

(defun eliza-eres (x)
  (if (or (member x *eres* :test #'string-equal)
          (member x *is0* :test #'string-equal))
      (list "si soy" x)
      (list "no soy" x)))

;;; Familia: cada registro contiene (madre hija) o (padre hija).
(defparameter *madres* '(("norma" "esthela") ("norma" "erika") ("norma" "celeste")))
(defparameter *padres* '(("no tiene" "esthela") ("no tiene" "erika")
                         ("no tiene" "celeste") ("no tiene" "norma")))

(defun buscar-padres (x hechos)
  (cond ((null hechos) nil)
        ((string-equal x (second (first hechos)))
         (cons (first (first hechos)) (buscar-padres x (rest hechos))))
        (t (buscar-padres x (rest hechos)))))

(defun buscar-hijas (x hechos)
  (cond ((null hechos) nil)
        ((string-equal x (first (first hechos)))
         (cons (second (first hechos)) (buscar-hijas x (rest hechos))))
        (t (buscar-hijas x (rest hechos)))))

(defun familia (relacion x)
  (case relacion
    (madre (buscar-padres x *madres*))
    (padre (buscar-padres x *padres*))
    ((hijas hijos) (buscar-hijas x *madres*))
    ((hermanas hermanos)
     (let ((m (first (buscar-padres x *madres*))))
       (if m (remove x (buscar-hijas m *madres*) :test #'string-equal) nil)))))

(defun respuesta-familia (relacion x)
  (let ((r (familia relacion x)))
    (cond ((null r) (list "no tengo informacion sobre esa relacion"))
          ((and (eq relacion 'padre) (equal r '("no tiene")))
           (list x "no tiene padre"))
          ((eq relacion 'madre) (append (list "la madre de" x "es") r))
          ((eq relacion 'padre) (append (list "el padre de" x "es") r))
          (t (append (list (string-downcase (symbol-name relacion)) "de" x "son") r)))))

(defun elizafam (relacion x y)
  (let ((r (familia (if (eq relacion 'hermana) 'hermanas relacion) y)))
    (if (and (not (string-equal x "no tiene")) (member x r :test #'string-equal))
        (list "si" x "es" (string-downcase (symbol-name relacion)) "de" y)
        (list "no tengo registrada esa relacion"))))

(defun mostrar-familia ()
  (loop for hecho in *madres* do
        (format t "~a madre ~a padre ~a~%" (second hecho) (first hecho)
                (first (familia 'padre (second hecho)))))
  (format t "norma padre ~a~%" (first (familia 'padre "norma"))))

;;; Asistente medico educativo. Cada registro es (enfermedad sintomas info cuidado especialistas).
(defparameter *enfermedades*
  '(
    ("hepatitis_a" ("cansancio" "nauseas" "dolor_abdominal" "fiebre" "orina_oscura" "ictericia")
      "La hepatitis A es una infeccion del higado causada por un virus. Se transmite por contacto cercano o alimentos y agua contaminados."
      "Consulta pronto a un medico para una prueba de sangre. Descansa, hidrátate, evita alcohol y no tomes medicamentos sin consultar. Lava tus manos y no prepares alimentos para otros si hay sospecha de infeccion."
      ("medicina_general" "gastroenterologia"))
    ("osteoporosis" ("fractura_leve" "perdida_estatura" "espalda_encorvada" "dolor_espalda")
      "La osteoporosis debilita los huesos y aumenta el riesgo de fracturas. Puede no producir sintomas hasta que ocurre una fractura."
      "Consulta por una evaluacion y una densitometria osea si corresponde. Cuida tu alimentacion, calcio y vitamina D; realiza actividad fisica segura y evita caidas. No te automediques."
      ("medicina_general" "endocrinologia" "reumatologia"))
  ))

(defparameter *preguntas-medicas*
  '(
    ("cansancio" "Tienes cansancio inusual?")
    ("nauseas" "Tienes nauseas?")
    ("dolor_abdominal" "Tienes dolor abdominal?")
    ("fiebre" "Tienes fiebre?")
    ("orina_oscura" "Tu orina esta muy oscura?")
    ("ictericia" "Tienes los ojos o la piel amarillos?")
    ("fractura_leve" "Has sufrido una fractura con un golpe leve?")
    ("perdida_estatura" "Has notado que has perdido estatura?")
    ("espalda_encorvada" "Has notado tu espalda mas encorvada?")
    ("dolor_espalda" "Tienes dolor de espalda persistente o repentino?")
  ))

(defun datos-enfermedad (e)
  (find-if (lambda (dato) (string-equal e (first dato))) *enfermedades*))

(defun sintomas (e) (second (datos-enfermedad e)))
(defun informacion (e) (third (datos-enfermedad e)))
(defun cuidado (e) (fourth (datos-enfermedad e)))
(defun especialistas (e) (nth 4 (datos-enfermedad e)))

(defun especialistas-sintoma (s)
  (remove-duplicates
   (mapcan (lambda (dato)
             (if (member s (second dato) :test #'string-equal)
                 (mapcar #'identity (nth 4 dato)) nil)) *enfermedades*)
   :test #'string-equal))

(defun buscar (confirmados e)
  (cond ((null confirmados) 0)
        ((member (first confirmados) (sintomas e) :test #'string-equal)
         (+ 1 (buscar (rest confirmados) e)))
        (t (buscar (rest confirmados) e))))

(defun cant-sint (e) (length (sintomas e)))

(defun diagnostico (confirmados e)
  (if (> (cant-sint e) 0)
      (/ (* (buscar confirmados e) 100.0) (cant-sint e)) 0))

(defun distincion-fuerte (s e)
  (let ((n (buscar s e)))
    (cond ((string-equal e "hepatitis_a")
           (or (>= n 3) (and (>= n 2)
                             (or (member "ictericia" s :test #'equal)
                                 (member "orina_oscura" s :test #'equal)))))
          ((string-equal e "osteoporosis")
           (and (>= n 2)
                (or (member "fractura_leve" s :test #'equal)
                    (member "perdida_estatura" s :test #'equal)
                    (member "espalda_encorvada" s :test #'equal)))))))

(defun arbol-diagnostico (s)
  (let ((h (distincion-fuerte s "hepatitis_a"))
        (o (distincion-fuerte s "osteoporosis")))
    (cond ((and h (not o)) "hepatitis_a")
          ((and o (not h)) "osteoporosis")
          (t nil))))

;;; Lectura de si/no, compartida por el cuestionario y el Akinator.
(defun preguntar (texto)
  (loop
    (format t "~%~a (s/n): " texto)
    (finish-output)
    (let ((linea (read-line *standard-input* nil nil)))
      (when (null linea) (return 'cancelar))
      (let ((respuesta (first (clean-and-tokenize linea))))
        (cond ((member respuesta '("s" "si" "sí") :test #'equal) (return t))
              ((member respuesta '("n" "no") :test #'equal) (return nil))
              ((equal respuesta "adios") (return 'cancelar))
              (t (format t "Escribe si o no (o adios para cancelar).~%")))))))

(defun preguntar-sintomas (preguntas)
  (if (null preguntas) nil
      (let ((r (preguntar (second (first preguntas)))))
        (if (eq r 'cancelar) '(cancelar)
            (let ((restantes (preguntar-sintomas (rest preguntas))))
              (if (eq r t) (cons (first (first preguntas)) restantes) restantes))))))

(defun reporte (s)
  (format t "~%Coincidencias con la base de conocimientos (no probabilidad clinica):~%")
  (loop for dato in *enfermedades* do
        (let* ((e (first dato)) (p (buscar s e)) (total (cant-sint e)))
          (format t "~a: ~a de ~a (~,2f%) - ~a~%" e p total (diagnostico s e)
                  (cond ((= p total) "completa") ((> p 0) "parcial") (t "ninguna"))))))

(defun mostrar-resultado-medico (e)
  (if e
      (progn (format t "Coincidencias orientativas con ~a.~%~a~%~a~%" e (informacion e) (cuidado e))
             (format t "Especialistas: ~{~a~^, ~}~%" (especialistas e))
             (format t "El resultado no confirma una enfermedad.~%"))
      (format t "Coincidencias insuficientes o ambiguas. Esto no descarta enfermedades.~%Consulta a un medico si tienes molestias.~%")))

(defun revisar-sintomas ()
  (format t "Cuestionario educativo; no sustituye un diagnostico medico.~%")
  (let ((s (preguntar-sintomas *preguntas-medicas*)))
    (if (member 'cancelar s)
        (format t "Consulta cancelada.~%")
        (progn (reporte s)
               (mostrar-resultado-medico (arbol-diagnostico s))
               (when (member "ictericia" s :test #'equal)
                 (format t "Por la coloracion amarilla de ojos o piel, busca valoracion medica pronta.~%"))
               (when (member "fractura_leve" s :test #'equal)
                 (format t "Si sospechas una fractura reciente, busca atencion medica sin demora.~%"))))))

(defun consulta-medica (consulta e)
  (if (eq consulta 'especialistas_sintoma)
      (or (especialistas-sintoma e) (list "no conozco ese sintoma"))
      (if (datos-enfermedad e)
          (case consulta
            (informacion (list (informacion e)))
            (cuidado (list (cuidado e)))
            (sintomas (sintomas e))
            (especialistas (especialistas e)))
          (list "no conozco esa enfermedad"))))

;;; Akinator: se conserva el arbol original de 16 animales.
(defparameter *arbol-animales*
  '(pregunta "Vive principalmente en el agua?"
     (pregunta "Es mamifero?"
       (pregunta "Suele medir mas de cinco metros cuando es adulto?"
         (pregunta "Tiene coloracion blanca y negra muy marcada?"
           (resultado "Orca")
           (resultado "Ballena azul"))
         (pregunta "Tiene aleta dorsal?"
           (resultado "Delfin comun")
           (resultado "Manati")))
       (pregunta "Tiene columna vertebral?"
         (pregunta "Su esqueleto es de cartilago?"
           (resultado "Tiburon")
           (resultado "Pez payaso"))
         (pregunta "Tiene ocho brazos?"
           (resultado "Pulpo")
           (resultado "Medusa"))))
     (pregunta "Puede volar?"
       (pregunta "Es un ave?"
         (pregunta "Es principalmente nocturna?"
           (resultado "Buho")
           (resultado "Aguila"))
         (pregunta "Produce miel?"
           (resultado "Abeja")
           (resultado "Mariposa")))
       (pregunta "Es una mascota domestica comun?"
         (pregunta "Ladra?"
           (resultado "Perro")
           (resultado "Gato"))
         (pregunta "Tiene rayas en el cuerpo?"
           (resultado "Cebra")
           (resultado "Elefante"))))))


(defun animales-del-arbol (nodo)
  (case (first nodo)
    (resultado (list (second nodo)))
    (pregunta (append (animales-del-arbol (third nodo))
                      (animales-del-arbol (fourth nodo))))))

(defun recorrer-arbol (nodo)
  (case (first nodo)
    (resultado (format t "~%Mi respuesta es: ~a~%" (second nodo)))
    (pregunta
     (let ((r (preguntar (second nodo))))
       (cond ((eq r 'cancelar) (format t "Juego cancelado.~%"))
             (r (recorrer-arbol (third nodo)))
             (t (recorrer-arbol (fourth nodo))))))))

(defun akinator-animales ()
  (format t "~%=== AKINATOR: ANIMALES ===~%")
  (format t "Animales disponibles:~%~{~a~^, ~}~%" (animales-del-arbol *arbol-animales*))
  (format t "Piensa en uno y no me digas cual.~%")
  (recorrer-arbol *arbol-animales*))

;;; Flags: conectan las plantillas con las bases de conocimiento.
(defun handle-flag (flag indices input resp)
  (let ((x (if indices (get-token-at input (first indices)) nil))
        (y (if (rest indices) (get-token-at input (second indices)) nil)))
    (case flag
      (flagLike (eliza-likes x))
      (flagDo (eliza-does x))
      (flagIs (eliza-is x))
      (flagEres (eliza-eres x))
      (flagfam (respuesta-familia (second resp) x))
      (flagrel (elizafam (second resp) x y))
      (flagcuenta (list x "tiene" (length (familia 'hijas x)) "hijas"))
      (flagmostrar (mostrar-familia) (list "fin de la consulta familiar"))
      (flagmed (revisar-sintomas) (list "fin de la consulta medica"))
      (flagmedinfo (consulta-medica (second resp) (if x x (string-downcase (symbol-name (third resp))))))
      (flagenfermedades (mapcar #'first *enfermedades*))
      (flagakinator (akinator-animales) (list "podemos jugar otra vez")))))

(defun find-matching-template (input)
  (find-if (lambda (tpl) (match-template (first tpl) input)) *templates*))

(defun respond-to (input)
  (let* ((tpl (find-matching-template input))
         (resp (second tpl))
         (indices (third tpl)))
    (if (member (first resp) '(flagLike flagDo flagIs flagEres flagfam flagrel
                                flagcuenta flagmostrar flagmed flagmedinfo flagenfermedades flagakinator))
        (format t "~{~a~^ ~}~%" (handle-flag (first resp) indices input resp))
        (format t "~{~a~^ ~}~%" (build-response-from-resp resp indices input)))))

(defun eliza-loop ()
  (format t "Hola, mi nombre es Eliza, tu chatbot.~%")
  (format t "Puedes escribir: eliza revisar sintomas, eliza akinator o eliza mostrar familia.~%")
  (loop
    (format t "~%> ")
    (finish-output)
    (let ((linea (read-line *standard-input* nil nil)))
      (when (null linea) (return))
      (let ((tokens (clean-and-tokenize linea)))
        (cond ((member (first tokens) '("adios" "bye") :test #'equal)
               (format t "Adios. Espero haberte ayudado.~%") (return))
              (t (respond-to tokens)))))))

(eliza-loop)
