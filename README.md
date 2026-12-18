# Blox Fruits Hub — interface mobile

Prototype d'interface Lua pour une expérience Roblox contrôlée par le développeur.

## Fonctionnalités présentes

- Quatre interrupteurs indépendants : Auto Farm, Auto Quest, Auto Chest et Auto Boss.
- Interface sombre adaptée aux petits écrans.
- Panneau déplaçable au toucher et à la souris.
- Bouton pour réduire et rouvrir le panneau.
- Journal d'activité visible avec horodatage et sortie console.
- Les états ON/OFF sont locaux à l'interface et ne sont pas sauvegardés.

## Fichier principal

- \`src/StarterPlayerScripts/BloxFruitsHubDemo.client.lua\`

## Installation dans une expérience Roblox contrôlée

1. Ouvre ton expérience dans Roblox Studio.
2. Dans l'Explorateur, ouvre \`StarterPlayer > StarterPlayerScripts\`.
3. Crée un \`LocalScript\`.
4. Copie le contenu du fichier Lua ci-dessus dans ce \`LocalScript\`.
5. Lance \`Play\` et vérifie l'interface avec l'émulateur d'appareil mobile.

## Limites et sécurité

Cette version est une interface locale : les boutons changent leur état visuel et ajoutent une ligne au journal. Ils ne combattent pas, ne terminent pas de quêtes, ne collectent pas de coffres et ne contrôlent pas le jeu officiel Blox Fruits. Elle ne contient aucun injecteur, exploit ou contournement anti-triche.

Pour effectuer de vrais essais de sécurité, les vérifications doivent être implémentées côté serveur dans une expérience que tu possèdes ou que les administrateurs t'ont explicitement autorisé à modifier. Les résultats doivent être consignés sans perturber les joueurs ni contourner les protections.

## État du projet

- [x] Interface mobile avec quatre interrupteurs.
- [x] Déplacement tactile/souris.
- [x] Réduction et réouverture du panneau.
- [x] Journal d'activité visible et console.
- [ ] Vérification sur plusieurs tailles d'écran.
- [ ] Ajouter des tests côté serveur dans un environnement Roblox contrôlé.
