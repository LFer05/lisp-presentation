# Lisp Presentation – Live Coding Demo

Code from our class presentation on **Lisp**, the second-oldest high-level programming language still in use (created in 1958 by John McCarthy).

**By:** Diego Martinez & Luisania Fernandez

## What the demo shows

1. **Prefix notation:** `(* (+ 3 4) 5)` → `35`
2. **Variables** with `defvar`
3. **Functions and recursion:** a `factorial` function
4. **Bignums:** `(factorial 30)` gives an exact 33-digit answer
5. **Higher-order functions:** `mapcar` with a `lambda`
6. **Code is data:** a list that runs as code with `eval`

## How to run it

**Online (no install):** go to [onecompiler.com/commonlisp](https://onecompiler.com/commonlisp), paste in `demo.lisp`, and press **Run**.

**On your computer:** install [SBCL](https://www.sbcl.org/), then run:

```
sbcl --script demo.lisp
```
