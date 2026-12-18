# Blox Fruits Hub — prototype mobile

Ce dépôt commence comme un prototype d'interface Roblox Studio destiné à un projet que tu contrôles.

## Contenu

- `src/StarterPlayerScripts/BloxFruitsHubDemo.client.lua` : interface tactile avec quatre interrupteurs indépendants (Auto Farm, Auto Quest, Auto Chest et Auto Boss).
- Panneau déplaçable à la souris ou au toucher.
- Les boutons changent uniquement leur état local et écrivent un message dans la console.

## Installation dans Roblox Studio

1. Ouvre ton propre jeu dans Roblox Studio.
2. Dans l'Explorateur, ouvre `StarterPlayer > StarterPlayerScripts`.
3. Crée un `LocalScript`.
4. Copie le contenu de `BloxFruitsHubDemo.client.lua` dans ce LocalScript.
5. Lance un test avec `Play`, puis vérifie l'interface sur une fenêtre mobile via l'émulateur d'appareil.

## Limites importantes

Ce prototype est une interface de démonstration. Les interrupteurs ne réalisent pas de farm, de quête, de collecte ou de combat et ne contrôlent pas le jeu officiel Blox Fruits. Il ne contient aucun exploit, injecteur ou contournement anti-triche. Les futures mécaniques devront être développées côté serveur dans une expérience Roblox que tu possèdes ou administres.

## État du projet

- [x] Première interface mobile de démonstration.
- [x] Quatre interrupteurs indépendants.
- [x] Déplacement tactile/souris.
- [ ] Ajouter des mécaniques de jeu légitimes dans une expérience Roblox contrôlée par le développeur.
- [ ] Tester l'affichage sur plusieurs tailles d'écran.
