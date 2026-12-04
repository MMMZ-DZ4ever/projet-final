#!/bin/bash

# Se placer dans le dossier du projet
cd ~/serveur/projet-final || exit 1

# Récupérer les dernières modifications depuis GitHub
git pull || exit 1

# Reconstruire l'image Docker
docker build -t projet-final . || exit 1

# Supprimer l'ancien conteneur
docker rm -f site 2>/dev/null

# Lancer le nouveau conteneur
docker run -d --name site -p 8081:80 projet-final || exit 1

# Attendre que le site soit prêt (maximum 10 secondes)
for i in {1..10}; do
    if curl -fsS http://projet.test:8081 > /dev/null; then
        echo "Déploiement réussi"
        exit 0
    fi
    sleep 1
done

# Afficher une erreur si le site ne répond toujours pas
echo "Échec du déploiement"
exit 1
