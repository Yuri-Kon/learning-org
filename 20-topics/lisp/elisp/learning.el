(emacs-version)
'(this is a list includes "text between quotation marks.")
(+ 2 2)
'(this is a quoted list)
(this is an unqueted list)
(+ 2 (+ 3 3))
(message "The name of this buffer is: %s" (buffer-name))
(message "The value of fill-column is %d." fill-column)
(setq flowers '(rose violet daisy buttercup))
(setq counter 0)
(setq counter (+ counter 1))
counter

(= ?Q 81)
(current-buffer)

(buffer-size)
(point)
(point-min)


(defun say-hello (name)
  (interactive "sInput your name: ")
  (message "Hello, %s!" name))

(defmacro my-unless (test then)
  "when TEST is False execute THEN"
  `(if (not ,test)
       ,then))

(my-unless (> 1 2)
           (message "1 is not greater than 2"))

(progn (message "Hello world")
       (message "Hello Lisp"))


;; optional and rest arguments
(funcall (lambda (a b c) (+ a b c))
         1 (* 2 3) (- 5 4))

(funcall (lambda (n) (1+ n))        ; One required
         1)                         ; requires exactly one argument

(funcall (lambda (n &optional n1)   ; One required and one optional
           (if n1 (+ n n1) (1+ n))) ; 1 or 2 arguments
         1 3)

(funcall (lambda (n &rest ns)       ; One required and one rest
           (+ n (apply '+ ns)))     ; 1 or more arguments
         1 2 3 4 5)

(funcall (lambda (n &rest ns)
           (message "%s" ns))
         1 nil)

;; my-unless
(defmacro my-unless (test &rest then)
  "when TEST is False execute (THEN)"
  `(if (not ,test)
       (progn ,@then)))

(macroexpand-1 '(my-unless nil (message "first") (message "second")))

(my-unless nil
           (+ 1 2))

(let ((x 10))
  (my-unless nil
             (setq x (+ x 1))
             x))

(macroexpand-1
 '(my-unless condition
             (message "Hello")
             (message "World")))

(if (not condition) (progn (message "Hello") (message "World")))

(macroexpand-1
 '(unless condition
             (message "Hello")
             (message "World")))

(if condition nil (message "Hello") (message "World"))
(cons 1 '(2 3))


;; cons cell

(cons 1 (cons 2 nil))
(cons 1 '(2 3))
(cons '(1 2) '(3 4))
(list '(1 2) '(3 4))

(let ((x '((1 2) (3 4) (5 6))))
  (cdr (car x)))

(defun nth (n list)
  "Returns the Nth element of LIST"
  (car (nthcdr n list)))

(nth 4 '("one" "two" "three" "four"))
(nthcdr 4 '("one" "two" "three" "four"))


(let* ((a (list 1 2 3))
       (b (cons 0 a)))
  (setcar a 100)
  (list a b))

(let* ((a (list 1 2 3))
        (b (cons 0 a)))
  (setq a (list 100 200 300))
  (list a b))

(let* ((a (list 1 2 3))
       (b (cdr a)))
  (setcdr b (list 4 5))
  (list a b))

(let* ((a (list (list 1 2) (list 3 4)))
       (b (copy-sequence a))
       (c (copy-tree a)))
  (setcar (car a) 100)
  (list a b c)) 

(let* ((a (list (list 1 2) (list 3 4)))
       (b (copy-tree a)))
  (equal a b))


;; copy and shared
(setq a (list (list 1 2) (list 3 4)))
(setq b (copy-sequence a))
(eq (car a) (car b))
(eq (cdr a) (cdr b))
(eq (cdr (cdr a)) (cdr (cdr b)))
(setq c a)
(eq a c)

;; 下面两种写法等价
(if buffer-file-name
    (file-name-nondirectory buffer-file-name)
  (buffer-name))

(or (and buffer-file-name
         (file-name-nondirectory buffer-file-name))
    buffer-name)
