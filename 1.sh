DEB=$(ls -t | grep .deb)

echo "Instalando dependências"

sudo dnf install -y alien rpm-build

echo "Convertendo .deb para .rpm"
sudo alien --to-rpm "$DEB"

ARQUIV0_RPM=$(ls -t | grep .rpm)

echo "Instalando pacote convertido: $ARQUIV0_RPM"

sudo rpm -i "$ARQUIV0_RPM"
sudo dnf install -f -y

echo "Feito"
