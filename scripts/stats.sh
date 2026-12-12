#!/bin/bash

# Définir le nom du conteneur
CONTENEUR="site"

# Vérifier que le conteneur existe
if ! docker inspect "$CONTENEUR" >/dev/null 2>&1; then
    echo "Erreur : le conteneur $CONTENEUR n'existe pas."
    exit 1
fi

# Récupérer uniquement les requêtes HTTP dans les logs
REQUETES=$(docker logs "$CONTENEUR" 2>/dev/null | grep ' - - ')

# Vérifier qu'il y a des visites
if [ -z "$REQUETES" ]; then
    echo "Aucune visite trouvée."
    exit 1
fi

# Compter le nombre total de requêtes
NB_REQUETES=$(echo "$REQUETES" | wc -l)

# Compter le nombre de réponses 404
NB_404=$(echo "$REQUETES" | grep -c '" 404 ')

# Trouver l'adresse IP la plus active
IP_ACTIVE=$(echo "$REQUETES" | cut -d ' ' -f1 | sort | uniq -c | sort -rn | head -n 1 | sed 's/^ *[0-9]* //')

# Trouver la page la plus demandée
PAGE_POPULAIRE=$(echo "$REQUETES" | cut -d '"' -f2 | cut -d ' ' -f2 | sort | uniq -c | sort -rn | head -n 1 | sed 's/^ *[0-9]* //')

# Afficher les statistiques
echo "===== Statistiques du serveur ====="
echo "Nombre total de requêtes : $NB_REQUETES"
echo "Nombre de réponses 404 : $NB_404"
echo "IP la plus active : $IP_ACTIVE"
echo "Page la plus demandée : $PAGE_POPULAIRE"
