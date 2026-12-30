;;; DisplayOrder.lsp
;;; Quick command-line shortcuts for the Display Order tools.
;;;
;;;   DF  - Bring to Front
;;;   DB  - Send to Back
;;;   DAO - Bring Above Object
;;;   DBO - Send Under Object
;;;
;;; Each command prompts for object selection, then applies the order.

;; Bring to Front
(defun c:DF (/ ss)
  (prompt "\nSelect objects to bring to FRONT: ")
  (if (setq ss (ssget))
    (command "_.DRAWORDER" ss "" "_Front")
    (prompt "\nNothing selected."))
  (princ)
)

;; Send to Back
(defun c:DB (/ ss)
  (prompt "\nSelect objects to send to BACK: ")
  (if (setq ss (ssget))
    (command "_.DRAWORDER" ss "" "_Back")
    (prompt "\nNothing selected."))
  (princ)
)

;; Bring Above Object
(defun c:DAO (/ ss)
  (prompt "\nSelect objects to bring ABOVE another object: ")
  (if (setq ss (ssget))
    (progn
      (command "_.DRAWORDER" ss "" "_Above")
      (while (> (getvar "CMDACTIVE") 0)
        (command pause)))
    (prompt "\nNothing selected."))
  (princ)
)

;; Send Under Object
(defun c:DBO (/ ss)
  (prompt "\nSelect objects to send UNDER another object: ")
  (if (setq ss (ssget))
    (progn
      (command "_.DRAWORDER" ss "" "_Under")
      (while (> (getvar "CMDACTIVE") 0)
        (command pause)))
    (prompt "\nNothing selected."))
  (princ)
)

(princ "\nDisplay Order commands loaded: DF, DB, DAO, DBO.")
(princ)
