#!/usr/bin/env bash

session=$(tmux list-sessions -F "#{session_name}" 2>/dev/null | fzf --exit-0) && tmux attach-session -t "$session" || tmux new -s main
