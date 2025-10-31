# 🐧 Mon Poste de Travail Linux : linux-setup

> ⚙️ Mon environnement de bureau Linux personnalisé. **Dotfiles** essentiels, configuration **Hyprland** (Wayland), Waybar, Neovim, et scripts de déploiement (**Arch Linux**) pour une installation rapide.

## ⚙️ Stack Technique et Logiciels

| Composant | Technologie/Logiciel | Rôle | Configuration dans le Dépôt |
| :--- | :--- | :--- | :--- |
| **Window Manager** | **Hyprland** (Wayland) | Gestionnaire de fenêtres en Tiling dynamique. | `/hyprland/` |
| **Barre de Statut** | **Waybar** | Affichage des informations système et modules. | `/waybar/` |
| **Terminal** | **Kitty ou Alacritty** | Émulateur de terminal rapide. | `/kitty/` ou `/alacritty/` |
| **Shells** | **Bash** et **Fish** | Environnements de ligne de commande. | `/bash/` et `/fish/` |
| **Éditeur** | **Neovim** | Configuration pour l'édition de code. | `/nvim/` |
| **Déploiement** | **Scripts Bash personnalisés** | Automatisation des liens symboliques. | `/scripts/deploy.sh` |

## 📦 Déploiement et Installation

L'installation de ces configurations repose sur la création de **liens symboliques** depuis ce dépôt vers votre répertoire personnel (`~`). Le script `deploy.sh` automatise ce processus.

### 1. Cloner le Dépôt

Clonez le dépôt dans un répertoire dédié, par exemple `~/dotfiles` :

```bash
git clone [https://github.com/eberess/linux-setup.git](https://github.com/eberess/linux-setup.git) ~/dotfiles
cd ~/dotfiles
```

### 2. Lancement du Déploiement

Exécutez le script d'installation. Il gérera la création des liens symboliques et sauvegardera vos fichiers de configuration existants (.bak).
```bash
chmod +x scripts/deploy.sh
./scripts/deploy.shh
```

### 3. Finalisation

- Shells : Ouvrez une nouvelle session Fish ou Bash pour charger les nouvelles configurations (config.fish ou .bashrc).

- Environnement : Déconnectez-vous et reconnectez-vous, ou redémarrez Hyprland (hyprctl reload) pour que les changements prennent effet.

## 📁 Structure des Dossiers de Configuration

Les configurations sont divisées pour une meilleure organisation et maintenance :

- ```/hyprland``` (vers ~/.config/hypr)
- - ```hyprland.conf``` : Fichier principal qui importe les autres configurations (via source = ...).
- - ```variables.conf``` : Variables, couleurs et chemins.
- - ```keybindings.conf``` : Tous les raccourcis clavier.
- - ```execs.conf``` : Programmes lancés au démarrage (Waybar, Agents, etc.).
- ```/fish``` (vers ~/.config/fish)
- - ```config.fish``` : Configuration principale de Fish.
- ```/bash``` (vers ~)
- - ```.bashrc``` : Configuration de Bash.
- ```/scripts``` :
- - ```deploy.sh``` : Script de déploiement (création des liens symboliques).
- - ```[autres_scripts].sh``` : Scripts utilitaires appelés par Hyprland (ex: changement de thème, gestion de la luminosité).