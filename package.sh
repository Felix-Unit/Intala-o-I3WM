#!/usr/bin/env bash

set -e

if [ "$EUID" -ne 0 ]; then
  echo "Por favor, rode este script como root (use sudo)."
  exit 1
fi

echo "====================================================="
echo " Preparando a instalação do seu novo ambiente i3wm..."
echo "====================================================="
echo ""

# ------------------------------------------------------------------------------
# Seção de Perguntas (Interatividade com IF)
# ------------------------------------------------------------------------------
echo "[1/3] Escolha o seu painel de status:"
echo "  1) i3blocks (Simples, nativo, consome quase nada)"
echo "  2) polybar (Mais bonito, altamente customizável)"
read -p "Digite 1 ou 2: " escolha_barra

if [ "$escolha_barra" = "1" ]; then
    PAINEL="i3blocks"
    echo "-> Você escolheu i3blocks."
elif [ "$escolha_barra" = "2" ]; then
    PAINEL="polybar"
    echo "-> Você escolheu polybar."
else
    echo "-> Opção inválida. Vou instalar o i3blocks por padrão."
    PAINEL="i3blocks"
fi
echo ""

echo "[2/3] Escolha o gerenciador de arquivos:"
echo "  1) pcmanfm (Leve, direto ao ponto)"
echo "  2) thunar (O clássico do XFCE, muito robusto)"
read -p "Digite 1 ou 2: " escolha_fm

if [ "$escolha_fm" = "1" ]; then
    FM="pcmanfm"
    echo "-> Você escolheu pcmanfm."
elif [ "$escolha_fm" = "2" ]; then
    FM="thunar"
    echo "-> Você escolheu thunar."
else
    echo "-> Opção inválida. Vou instalar o pcmanfm por padrão."
    FM="pcmanfm"
fi
echo ""

echo "[3/3] Escolha o gerenciador de papel de parede (wallpaper):"
echo "  1) nitrogen (Interface gráfica simples para escolher as imagens)"
echo "  2) feh (Poderoso, feito para rodar via terminal/scripts)"
read -p "Digite 1 ou 2: " escolha_wall

if [ "$escolha_wall" = "1" ]; then
    WALLPAPER="nitrogen"
    echo "-> Você escolheu nitrogen."
elif [ "$escolha_wall" = "2" ]; then
    WALLPAPER="feh"
    echo "-> Você escolheu feh."
else
    echo "-> Opção inválida. Vou instalar o nitrogen por padrão."
    WALLPAPER="nitrogen"
fi
echo ""

# ------------------------------------------------------------------------------
# Definição dos pacotes base
# ------------------------------------------------------------------------------
PACOTES_BASE="xorg i3-wm i3status i3lock xfce4-terminal suckless-tools j4-dmenu-desktop fzf arandr xdotool wmctrl ranger geany lxappearance fonts-open-sans fonts-inconsolata arc-theme network-manager pipewire pipewire-audio wireplumber alsa-utils pavucontrol lightdm lightdm-gtk-greeter"

echo "====================================================="
echo " Atualizando a lista de pacotes..."
echo "====================================================="
apt update

echo "====================================================="
echo " Instalando pacotes base e as suas escolhas..."
echo "====================================================="

apt install -y $PACOTES_BASE $PAINEL $FM $WALLPAPER

echo "====================================================="
echo " Instalação Concluída!"
echo "====================================================="
echo "Habilitando o LightDM para iniciar com o sistema..."
systemctl enable lightdm

echo "Lembre-se de criar o arquivo ~/.config/i3/config na primeira vez que logar."
echo "Boa sorte com o seu novo sistema minimalista!"