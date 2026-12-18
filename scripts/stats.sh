#!/bin/bash

# Définir le nom du conteneur
CONTENEUR="site"

# Vérifier que le conteneur existe
if ! docker inspect "$CONTENEUR" >/dev/null 2>&1; then
    echo "Erreur : le conteneur $CONTENEUR n'existe pas."
    exit 1
fi

# Récupérer uniquement les requêtes HTTP dans les logs
REQUETES=(dockerlogs"CONTENEUR" 2>/dev/null | grep ' - - ')

# Vérifier qu'il y a des visites
if [ -z "$REQUETES" ]; then
    echo "Aucune visite trouvée."
    exit 1
fi

# Compter le nombre total de requêtes
NB_REQUETES=(echo"REQUETES" | wc -l)

