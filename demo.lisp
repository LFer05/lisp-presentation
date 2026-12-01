;;;; demo.lisp
;;;; Live coding demo for our Lisp presentation
;;;; By Luisania Fernandez & Diego Martinez
;;;;
;;;; Run it online: https://onecompiler.com/commonlisp
;;;; (paste this whole file in and press Run)

;;; 1. Prefix math: operator first, then the numbers
(print (* (+ 3 4) 5))                 ; => 35

;;; 2. Variables
(defvar *name* "Student")
(format t "~%Hello, ~a!~%" *name*)    ; => Hello, Student!

;;; 3. Defining a function: recursive factorial
(defun factorial (n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(print (factorial 5))                 ; => 120
(print (factorial 30))                ; => 265252859812191058636308480000000 (bignums!)

;;; 4. Lists and higher-order functions
(print (mapcar (lambda (x) (* x x)) '(1 2 3 4 5)))   ; => (1 4 9 16 25)

;;; 5. Code is data (homoiconicity)
(defvar *code* '(+ 1 2 3))            ; this is just a list...
(print *code*)                        ; => (+ 1 2 3)
(print (eval *code*))                 ; ...but we can run it! => 6

;;; 6. Homoiconicity with Macros
;; C/C++ Style For Loop
(defmacro for (variable value condition end_statement &body body)
  ;; ` allows use of , / ,@
  `(let ((,variable ,value))
     ;; , evaluates symbol and ,@ splices list in
     (loop while ,condition do (progn ,@body ,end_statement))
     )
  )

(terpri)

(for i 0 (<= i 5) (setf i (+ i 1))
  (print i)
  (format t " ")
  )

;; Macro making Macro
(defmacro make_print(token)
  (let ((sym (intern (string-upcase (format nil "print_~A" token)))))
    `(defmacro ,sym() (progn
      (format t "~A" ,token)
      (terpri)
      ))
    )
  )

(terpri) (terpri)

(make_print "hello_world")
(print_hello_world)

;;; 7. Reflection
(defun same-type (a b)
  (and (subtypep (type-of b) (type-of a))
       (subtypep (type-of a) (type-of b)))
)

(print (same-type 'integer 3 2))
(print (same-type 1 "1"))

(terpri)

;;; ============================================
;;;  Everything here is incase we have the time
;;;  This is alot we probably won't
;;; ============================================

;;; 8. Object Oriented Programming

;; Function generics are made
(defgeneric description (object)
  (:documentation "Return a description of an object"))

;; Defined per type
(defmethod description ((object integer))
  (terpri)
  (format t "The integer ~D" object)
)

(defmethod description ((object float))
  (terpri)
  (format t "The float ~3,3f" object)
)

(description 10)

(description 3.14)

;; Empty parenthesis are super classes
(defclass vehicle ()
  ;; Accessor & Reader act like functions that
  ;;   work on class & subclass to return class' variable
  ((speed :accessor vehicle-speed
          :initarg :speed
          :type real
          :documentation "The vehicle's current speed."))
  (:documentation "The base class of vehicles")
  )

(defclass bicycle (vehicle)
  ((mass :reader bicycle-mass
         :initarg :mass
         :type real
         :documentation "The bike's mass."
    ))
  (:documentation "A bicycle")
  )

;; Create instance
(defvar *bicycle* (make-instance 'bicycle 
  :mass 10
  :speed 12
  ))

;; Description method for vehicle
(defmethod description ((object vehicle))
  (terpri)
  (format t "Vehicle (Speed: ")
  (write (vehicle-speed object))
  (format t ")")
  )

;; Method of superclass inherited
(description *bicycle*)

;; Method defined for bicycle
(defmethod description ((object bicycle))
  (terpri)
  (format t "Bicycle: (Speed: ")
  (write (vehicle-speed object))
  (format t ", Mass: ")
  (write (bicycle-mass object))
  (format t ")")
  )

(description *bicycle*)
