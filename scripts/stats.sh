#!/bin/bash

# Définir le nom du conteneur
CONTENEUR="site"

# Récupérer les logs du conteneur
LOGS=$(docker logs "$CONTENEUR" 2>/dev/null)

# Vérifier que le conteneur contient des logs
if [ -z "$LOGS" ]; then
    echo "Aucune visite trouvée ou conteneur inexistant."
    exit 1
fi

# Compter le nombre total de requêtes
NB_REQUETES=$(echo "$LOGS" | grep -c ' - - ')

# Compter le nombre de réponses 404
NB_404=$(echo "$LOGS" | grep -c '" 404 ')

# Trouver l'adresse IP ayant effectué le plus de requêtes
IP_ACTIVE=$(echo "$LOGS" | awk '{print $1}' | sort | uniq -c | sort -rn | head -n 1)

# Trouver la page la plus demandée
PAGE_POPULAIRE=$(echo "$LOGS" | awk '{print $7}' | sort | uniq -c | sort -rn | head -n 1)

# Afficher les statistiques
echo "===== Statistiques du serveur ====="
echo "Nombre total de requêtes : $NB_REQUETES"
echo "Nombre de réponses 404 : $NB_404"
echo "IP la plus active : $IP_ACTIVE"
echo "Page la plus demandée : $PAGE_POPULAIRE"
