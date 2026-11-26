
#!/bin/bash

# Émission Robot36 toutes les 60 secondes
INTERVAL=60
EMIT_DURATION=36

while true; do
    START=$(date +%s)

    # Nom de l'image basé sur la date et l'heure
    IMG=$(date +"%Y%m%d_%H%M%S")

    echo "[$(date)] Capture et émission Robot36..."

    make emit_r36 img="$IMG"

    END=$(date +%s)
    ELAPSED=$((END - START))

    # Temps restant avant la prochaine émission
    WAIT=$((INTERVAL - ELAPSED))

    if [ "$WAIT" -gt 0 ]; then
        echo "[$(date)] Attente de ${WAIT}s avant la prochaine émission..."
        sleep "$WAIT"
    else
        echo "[$(date)] L'émission a dépassé l'intervalle de 60s."
    fi
done
