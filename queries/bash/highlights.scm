;; extends

; Words that only close or join a block are quieter than the ones that steer it.
["then" "fi" "do" "done" "in" "esac"] @keyword.closing

((command_name (word) @keyword.return)
  (#any-of? @keyword.return "exit" "return" "break" "continue"))
