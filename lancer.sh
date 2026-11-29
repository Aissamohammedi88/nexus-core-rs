cat << 'EOF' > ~/fix_et_lancer_nexus.sh
#!/usr/bin/env bash
set -e

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BOLD='\033[1m'
NC='\033[0m'

echo -e "${CYAN}${BOLD}=== [COMPILATION PRO DE NEXUS-CORE] ===${NC}\n"

DOSSIER="$HOME/nexus-core"
if [ ! -d "$DOSSIER" ]; then
    echo -e "${RED}Dossier $DOSSIER introuvable. Extraction de l'archive...${NC}"
    mkdir -p "$DOSSIER"
    ARCHIVE=$(find "$HOME/Téléchargements" "$HOME" -maxdepth 2 -name "*nexus-core*.zip" 2>/dev/null | head -n 1)
    unzip -q -o "$ARCHIVE" -d "$DOSSIER"
fi

cd "$DOSSIER"

# 1. Rendre exécutables tous les scripts shell
chmod +x *.sh 2>/dev/null || true

# 2. Résoudre le bug Cargo.lock version 4
echo -e "${YELLOW}🔧 Ajustement du lockfile Cargo pour votre version locale de Rust...${NC}"
if [ -f "Cargo.lock" ]; then
    mv Cargo.lock Cargo.lock.v4.bak
    echo -e "  ${GREEN}✔ Cargo.lock v4 archivé, cargo va générer le lockfile compatible localement.${NC}"
fi

# 3. Compilation via le script build.sh natif ou via cargo
echo -e "\n${CYAN}🔨 Lancement de la compilation...${NC}"
if [ -f "build.sh" ]; then
    echo -e "${GREEN}Exécution de build.sh inclus dans le projet :${NC}"
    bash build.sh || cargo build --release
else
    cargo build --release
fi

# 4. Localisation du binaire produit
echo -e "\n${CYAN}🔍 Recherche de l'exécutable compilé...${NC}"
BINAIRE=$(find target/release -maxdepth 2 -type f -executable ! -name "*.so" ! -name "*.d" 2>/dev/null | head -n 1)

if [ -z "$BINAIRE" ]; then
    BINAIRE=$(find . -maxdepth 3 -type f -executable ! -name "*.sh" ! -name "*.so" 2>/dev/null | grep -E "nexus|core" | head -n 1)
fi

# 5. Création de la commande globale et du raccourci
if [ -n "$BINAIRE" ]; then
    CHEMIN_ABS="$(readlink -f "$BINAIRE")"
    echo -e "  ${GREEN}✔ Binaire identifié :${NC} $CHEMIN_ABS"

    if [ -w /usr/local/bin ] || sudo -n true 2>/dev/null; then
        cat << CMD | sudo tee /usr/local/bin/nexus-core > /dev/null
#!/usr/bin/env bash
cd "$DOSSIER" && "$CHEMIN_ABS" "\$@"
CMD
        sudo chmod +x /usr/local/bin/nexus-core 2>/dev/null || true
        echo -e "  ${GREEN}✔ Commande terminal 'nexus-core' activée dans /usr/local/bin${NC}"
    fi

    # Raccourci Bureau
    BUREAU="$HOME/Bureau"
    [ ! -d "$BUREAU" ] && BUREAU="$HOME/Desktop"
    if [ -d "$BUREAU" ]; then
        cat << LNK > "$BUREAU/NexusCore.desktop"
[Desktop Entry]
Version=1.0
Type=Application
Name=Nexus Core
Comment=Nexus Core Engine
Exec=$CHEMIN_ABS
Path=$DOSSIER
Terminal=true
Categories=Development;System;
StartupNotify=true
LNK
        chmod +x "$BUREAU/NexusCore.desktop"
        echo -e "  ${GREEN}✔ Raccourci Bureau créé : $BUREAU/NexusCore.desktop${NC}"
    fi

    echo -e "\n${GREEN}${BOLD}🚀 Lancement de Nexus Core...${NC}\n"
    "$CHEMIN_ABS"
else
    echo -e "${YELLOW}Compilation terminée. Vérifiez le dossier target/release pour les binaires ou app-tauri pour l'interface.${NC}"
fi
EOF

chmod +x ~/fix_et_lancer_nexus.sh
~/fix_et_lancer_nexus.sh
