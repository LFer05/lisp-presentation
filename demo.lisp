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

(terpri)
(terpri)

(make_print "hello_world")
(print_hello_world)
