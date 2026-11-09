;; Motor compartido del Akinator (Common Lisp)
;; Cada nodo interno: (pregunta TEXTO RAMA-SI RAMA-NO)
;; Cada hoja:        (resultado NOMBRE)

(defun preguntar (texto)
  (loop
    (format t "~%~a (s/n): " texto)
    (finish-output)
    (let ((respuesta (string-downcase
                      (string-trim '(#\Space #\Tab) (read-line)))))
      (cond
        ((member respuesta '("s" "si") :test #'string=) (return t))
        ((member respuesta '("n" "no") :test #'string=) (return nil))
        (t (format t "Escribe s o n, por favor.~%"))))))

(defun recorrer-arbol (nodo)
  (case (first nodo)
    (resultado
     (format t "~%Mi respuesta es: ~a~%" (second nodo)))
    (pregunta
     (if (preguntar (second nodo))
         (recorrer-arbol (third nodo))
         (recorrer-arbol (fourth nodo))))
    (otherwise (error "Nodo no valido: ~s" nodo))))

;; 5 niveles: 4 preguntas + 1 resultado. 16 posibles animales.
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

(defun akinator-animales ()
  (format t "~%=== AKINATOR: ANIMALES ===~%")
  (format t "Piensa en uno de los 16 animales del arbol.~%")
  (recorrer-arbol *arbol-animales*))

(akinator-animales)
