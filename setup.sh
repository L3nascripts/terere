#!/usr/bin/env bash
set -e

echo "Verificando dependências do sistema para o Terere..."

if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y python3 python3-tk
elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y python3 python3-tkinter
elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -Sy --noconfirm python tk
elif command -v zypper >/dev/null 2>&1; then
    sudo zypper install -y python3 python3-tk
else
    echo "Gerenciador de pacotes não reconhecido. Instale o pacote do Tkinter para a sua distro manualmente."
    exit 1
fi

if [ -f "requirements.txt" ] && [ -s "requirements.txt" ]; then
    python3 -m pip install --break-system-packages -r requirements.txt || python3 -m pip install -r requirements.txt
fi

echo "Tudo pronto! Iniciando o Terere..."
python3 main.py