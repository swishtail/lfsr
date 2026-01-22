;;; Computerphile LFSR examples
(import (chezscheme))

(define & bitwise-and)
(define V bitwise-ior) ; in R6RS, '|' is a reserved character
(define ^ bitwise-xor)
(define << bitwise-arithmetic-shift-left)
(define >> bitwise-arithmetic-shift-right)

;; Print n 4-bit states
(define (lfsr-4-bit state n)
  (if (not (zero? n))
      (begin
        (display (format "~4B\n" state))
        (let* ((newbit (& (^ state (>> state 1)) 1))
               (newstate (V (>> state 1) (<< newbit 3))))
          (lfsr-4-bit newstate (- n 1))))))

;; Print an endless stream of LSbs of 128-bit states
(define (lfsr-128-bit state)
  (begin
    (display (format "~B" (& state 1)))
    (let* ((newbit (& (^ (>> state 1) (>> state 2) (>> state 7)) 1))
           (newstate (V (>> state 1) (<< newbit 127))))
      (lfsr-128-bit newstate))))

;; (lfsr-4-bit #b1001 20)
;; (lfsr-128-bit (V (<< 1 127) 1))
