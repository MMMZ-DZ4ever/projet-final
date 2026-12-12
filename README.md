# projet-final

Projet final du module Linux & environnement de développement IA.
Nous déployons un site web (HTML/PHP) dans un conteneur Docker sur un
serveur Linux, avec deux scripts bash : un pour déployer, un pour
analyser la fréquentation.


# Installation sur un serveur neuf

# Cloner le dépôt

```bash
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/MMMZ-DZ4ever/projet-final.git
cd projet-final

# Déclarer le domaine local
echo "127.0.0.1 projet.test" | sudo tee -a /etc/hosts

# Effectuer le premier déploiement
./scripts/deploy.sh

# Vérifier que le site répond
curl http://projet.test:8081
```

## Les scripts

- `scripts/deploy.sh` : met à jour le code avec git, reconstruit l'image Docker, remplace le conteneur `site` sur le port 8081, puis vérifie avec `curl` que le site répond. Il affiche « Déploiement réussi », ou un message d'échec et s'arrête avec `exit 1`.
- `scripts/stats.sh` : lit le journal du conteneur avec `docker logs` et affiche le nombre de requêtes, le nombre d'erreurs 404, l'IP la plus active et la page la plus demandée. Il s'arrête avec un message clair si le conteneur n'existe pas ou n'a reçu aucune visite.


## Captures d'écran

### Déploiement
![Déploiement réussi](captures/deploy.png)

### Statistiques
![Statistiques du serveur](captures/stats.png)

### Vérification du site
![Site accessible avec curl](captures/curl.png)


## Qui a fait quoi

- MMMZ-DZ4ever : le site et le Dockerfile (PR #11), les scripts `deploy.sh` et `stats.sh` (PR #12).
- Messif Zakaria (msephra719-eng) : le README (issue #13).
