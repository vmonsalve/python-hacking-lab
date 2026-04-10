#!/bin/bash

SESSION="lab"

tmux new-session -d -s $SESSION

# Dividir pantalla en izquierda | derecha
tmux split-window -h -t $SESSION:0

# -------------------------
# IZQUIERDA (3 paneles)
# -------------------------
tmux select-pane -t $SESSION:0.1

tmux split-window -v -t $SESSION:0.0
tmux split-window -v -t $SESSION:0.0

# -------------------------
# DERECHA (4 paneles)
# -------------------------
tmux select-pane -t $SESSION:0.3

tmux split-window -v -t $SESSION:0.3
tmux split-window -v -t $SESSION:0.4
tmux split-window -v -t $SESSION:0.5


# Volver al panel principal (arriba izquierda)
tmux select-pane -t $SESSION:0.0

# Ejecutar menú automáticamente en panel izquierdo superior
tmux send-keys -t $SESSION:0.0 "cd /Users/vmonsalve/Estudios/Python && ./menu.sh" C-m

# Esperar a que contenedores estén levantados y abrir shells automáticamente
tmux send-keys -t $SESSION:0.1 "while ! docker info >/dev/null 2>&1; do sleep 1; done; while ! docker ps 2>/dev/null | grep -q attacker; do sleep 1; done; clear; docker exec -it attacker bash" C-m
tmux send-keys -t $SESSION:0.2 "while ! docker info >/dev/null 2>&1; do sleep 1; done; while ! docker ps 2>/dev/null | grep -q victim; do sleep 1; done; clear; docker exec -it victim bash" C-m
# LOGS (lado derecho)
# -------------------------
tmux send-keys -t $SESSION:0.3 "cd /Users/vmonsalve/Estudios/Python/workspace/logs && : > vsftpd.log && clear && tail -f vsftpd.log" C-m
tmux send-keys -t $SESSION:0.4 "cd /Users/vmonsalve/Estudios/Python/workspace/logs/apache2 && : > access.log && clear && tail -f access.log" C-m
tmux send-keys -t $SESSION:0.5 "cd /Users/vmonsalve/Estudios/Python/workspace/logs/apache2 && : > error.log && clear && tail -f error.log" C-m
tmux send-keys -t $SESSION:0.6 "cd /Users/vmonsalve/Estudios/Python/workspace/logs && : > auth.log && clear && tail -f auth.log" C-m

tmux attach -t $SESSION