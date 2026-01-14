FROM node:20-alpine

ENV NODE_ENV=production
WORKDIR /home/node/app

# IMPORTANT : Donner les droits du dossier à l'utilisateur node
# Sans cette ligne, le dossier appartient à root et npm ci échoue.
RUN chown -R node:node /home/node/app

# Copie des manifestes avec bonnes permissions
COPY --chown=node:node package*.json ./

# Passage immédiat en utilisateur non-root
USER node

# Installation propre (sans devDependencies) + nettoyage cache
RUN npm ci --omit=dev && npm cache clean --force

# Copie du code source avec bonnes permissions
COPY --chown=node:node . .

EXPOSE 3000
CMD ["node", "server.js"]
