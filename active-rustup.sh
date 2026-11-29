# 1. Installer / mettre à jour rustup officiel en mode rapide
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

# 2. Recharger l'environnement Cargo
source "$HOME/.cargo/env"

# 3. Installer la version stable récente et la nightly pour l'édition 2024
rustup default stable
rustup update

# 4. Relancer la compilation de nexus-core
cd ~/nexus-core
bash build.sh || cargo build --release
