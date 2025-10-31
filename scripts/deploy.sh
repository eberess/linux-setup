# Nom du dépôt et chemin de clonage
DOTFILES_DIR=~/dotfiles
REPO_NAME="linux-setup"

echo "--- Déploiement des Dotfiles pour $REPO_NAME ---"

# ----------------------------------------------------
# Fonction d'aide pour la création des liens symboliques
# ----------------------------------------------------

# Crée un lien symbolique d'un répertoire du dépôt vers ~/.config/
# Usage: link_config <NOM_DU_DOSSIER_REPO> <NOM_DU_DOSSIER_CONFIG_OPTIONNEL>
link_config() {
    REPO_SUBDIR="$1"
    CONFIG_NAME="${2:-$REPO_SUBDIR}" 
    
    REPO_DIR="$DOTFILES_DIR/$REPO_SUBDIR"
    CONFIG_DIR="$HOME/.config/$CONFIG_NAME"

    # Vérifie si le dossier source existe
    if [ ! -d "$REPO_DIR" ]; then
        echo "   [ERREUR] Le dossier $REPO_DIR est manquant. Saut."
        return
    fi
    
    # Vérifie si la destination existe et la sauvegarde si ce n'est pas un lien symbolique
    if [ -d "$CONFIG_DIR" ] && [ ! -L "$CONFIG_DIR" ]; then
        echo "   -> Sauvegarde de l'ancien $CONFIG_NAME vers $CONFIG_DIR.bak"
        mv "$CONFIG_DIR" "$CONFIG_DIR.bak"
    fi

    echo "   -> Création du lien symbolique: $CONFIG_NAME"
    # ln -sfn: créer un lien symbolique (-s), forcer l'opération (-f), ne pas suivre le lien (-n)
    ln -sfn "$REPO_DIR" "$CONFIG_DIR"
}

# Crée un lien symbolique pour un fichier directement dans $HOME (~/)
# Usage: link_home_file <CHEMIN_DU_FICHIER_REPO> <NOM_DU_FICHIER_HOME>
link_home_file() {
    REPO_PATH="$1"
    HOME_FILENAME="$2"
    
    REPO_FILE="$DOTFILES_DIR/$REPO_PATH"
    HOME_FILE="$HOME/$HOME_FILENAME"
    
    # Vérifie si le fichier source existe
    if [ ! -f "$REPO_FILE" ]; then
        echo "   [ERREUR] Le fichier $REPO_FILE est manquant. Saut."
        return
    fi

    # Vérifie si la destination existe et la sauvegarde si ce n'est pas un lien symbolique
    if [ -f "$HOME_FILE" ] && [ ! -L "$HOME_FILE" ]; then
        echo "   -> Sauvegarde de l'ancien $HOME_FILENAME vers $HOME_FILE.bak"
        mv "$HOME_FILE" "$HOME_FILE.bak"
    fi

    echo "   -> Création du lien symbolique: $HOME_FILENAME"
    ln -sfn "$REPO_FILE" "$HOME_FILE"
}


# ----------------------------------------------------
# 1. Déploiement des applications dans ~/.config
# ----------------------------------------------------
echo "Déploiement des configurations (.config/)..."
# Hyprland : lien vers ~/.config/hypr
link_config hypr hypr 
# Waybar : lien vers ~/.config/waybar
link_config waybar waybar
# Neovim : lien vers ~/.config/nvim
link_config nvim nvim
# Fish : lien vers ~/.config/fish
link_config fish fish 


# ----------------------------------------------------
# 2. Déploiement des fichiers racines
# ----------------------------------------------------
echo "Déploiement des fichiers racines (~/)..."

# Bash : .bashrc
link_home_file bash/.bashrc .bashrc


echo "--- Déploiement Terminé ! ---"
echo "Les configurations Hyprland, Waybar, Nvim, Bash et Fish sont liées."
echo "Veuillez redémarrer Hyprland ou vous reconnecter pour appliquer les changements."