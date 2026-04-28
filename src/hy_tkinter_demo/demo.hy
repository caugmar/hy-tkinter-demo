(import tkinter :as tk
        tkinter.messagebox :as msg)
(require hyrule [doto])

(defn ao-clicar []
  (.showinfo msg "Mensagem" "Olá do Hy!"))

(defn iniciar-app []
  (let [root (tk.Tk)]
    (doto root
      (.title "Demonstração Hy + Tkinter")
      (.geometry "300x150"))
    (let [label (tk.Label root :text "Interface Lisp em Python" :pady 10)]
      (.pack label))
    (let [botao (tk.Button root :text "Clique aqui" :command ao-clicar)]
      (.pack botao :pady 5))
    (.mainloop root)))

(iniciar-app)

