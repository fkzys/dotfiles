bind \e\[1\;5C forward-word
bind \e\[1\;5D backward-word
bind \cA beginning-of-line
bind \cE end-of-line
bind \e\[H  beginning-of-line
bind \e\[F  end-of-line
bind \e\[1~ beginning-of-line
bind \e\[4~ end-of-line
bind \e\[3~ delete-char
bind \cH backward-kill-word
bind \e\[3\;5~ kill-word
bind \e\[A up-or-search
bind \e\[B down-or-search

bind -M pager \e\[A up-line
bind -M pager \e\[B down-line
bind -M pager \e\[D backward-char
bind -M pager \e\[C forward-char
bind -M pager \e\[Z reverse-menu-complete
