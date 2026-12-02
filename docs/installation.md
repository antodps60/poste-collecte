Installation

Installer git :
sudo apt update sudo apt install -y git

Récupérer le script :
git clone https://github.com/antodps60/poste-collecte.git chmod +x poste-collecte/scripts/etat_systeme.sh

Lancer le script :
mkdir -p ~/rapports ./poste-collecte/scripts/etat_systeme.sh ~/rapports
