# i3wm Setup Script - Ambiente Minimalista Automatizado

Script interativo para instalar e configurar um ambiente completo com o gerenciador de janelas **i3** no Debian/Ubuntu.  
Ideal para quem deseja um sistema leve, altamente customizável e pronto para uso, com apenas um comando.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Shell](https://img.shields.io/badge/Shell-Bash-blue)

---

## ✨ Funcionalidades

- **Escolha interativa** durante a instalação:
  - Painel de status: **i3blocks** (leve e nativo) ou **polybar** (moderno e estiloso)
  - Gerenciador de arquivos: **pcmanfm** (minimalista) ou **thunar** (robusto)
  - Gerenciador de wallpaper: **nitrogen** (GUI simples) ou **feh** (linha de comando)
- Instalação dos **pacotes base essenciais** para o i3wm:
  - Xorg, i3, fontes, temas, terminal, áudio (PipeWire), rede, login gráfico e muito mais.
- Ativação automática do gerenciador de login LightDM.
- Tudo pronto para você iniciar a sessão e começar a usar.

---

## 📦 Pré‑requisitos

- Uma distribuição Debian, Ubuntu ou derivada (Linux Mint, Pop!_OS, etc.)
- Acesso de superusuário (`sudo`)
- Conexão com a internet para baixar os pacotes

---

## 🚀 Como usar

1. Clone o repositório:
   ```bash
   git clone https://github.com/seu-usuario/i3wm-setup.git
   cd i3wm-setup
   ```

2. Dê permissão de execução ao script:
   ```bash
   chmod +x package.sh
   ```

3. Execute como **root** (ou com `sudo`):
   ```bash
   sudo ./package.sh
   ```

4. Responda às três perguntas sobre suas preferências e aguarde a instalação terminar.

5. Reinicie o sistema (ou inicie o LightDM) e selecione **i3** na tela de login.

---

## 🧰 Pacotes instalados

O script instala os seguintes conjuntos de pacotes (além da sua escolha pessoal):

| Categoria | Pacotes |
|---|---|
| **Gráfico** | `xorg`, `i3-wm`, `i3status`, `i3lock`, `arandr` |
| **Ferramentas** | `suckless-tools`, `j4-dmenu-desktop`, `fzf`, `xdotool`, `wmctrl` |
| **Terminal** | `xfce4-terminal`, `ranger` |
| **Editor** | `geany` |
| **Aparência** | `lxappearance`, `arc-theme`, `fonts-open-sans`, `fonts-inconsolata` |
| **Áudio** | `pipewire`, `pipewire-audio`, `wireplumber`, `alsa-utils`, `pavucontrol` |
| **Rede** | `network-manager` |
| **Login** | `lightdm`, `lightdm-gtk-greeter` |
| **Opcionais** | `i3blocks` ou `polybar`; `pcmanfm` ou `thunar`; `nitrogen` ou `feh` |

Uma documentação detalhada sobre a função de cada pacote está disponível [aqui](docs/pacotes.md) (criada a partir do script).

---

## 🛠️ Personalização pós‑instalação

- O arquivo de configuração do i3 será gerado em `~/.config/i3/config` após o primeiro login – edite‑o livremente.
- Para aplicar um papel de parede automaticamente, adicione ao arquivo de configuração:
  - `nitrogen --restore` (se escolheu nitrogen)
  - `exec_always feh --bg-scale /caminho/para/imagem` (se escolheu feh)
- Altere temas e fontes com o **lxappearance**.
- Gerencie as redes com o ícone do NetworkManager ou pelo terminal (`nmtui`, `nmcli`).

---

## 📄 Licença

Distribuído sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais informações.

---

Feito com carinho para quem ama minimalismo e eficiência no Linux.
