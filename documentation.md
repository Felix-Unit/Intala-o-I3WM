Documentação detalhada sobre cada pacote instalado pelo script `package.sh`. A lista organiza os pacotes por categorias e explica seu papel no ambiente gráfico i3wm.

---

# Documentação dos pacotes do ambiente i3wm

Esta documentação descreve todos os pacotes que o script `package.sh` instala em sistemas baseados em Debian/Ubuntu. O script monta um ambiente minimalista com o gerenciador de janelas i3, complementado por ferramentas para status, arquivos, aparência e multimídia.

## Estrutura do documento
1. [Pacotes base (sempre instalados)](#pacotes-base)
2. [Pacotes opcionais (escolhidos pelo usuário)](#pacotes-opcionais)
   - [Painel de status](#painel-de-status)
   - [Gerenciador de arquivos](#gerenciador-de-arquivos)
   - [Gerenciador de papel de parede](#gerenciador-de-papel-de-parede)

---

## Pacotes base
Esses pacotes são instalados independentemente das escolhas do usuário e formam o esqueleto do sistema gráfico.

### `xorg`
**Meta-pacote do servidor gráfico X.Org**  
Fornece o sistema de janelas básico, drivers de vídeo, dispositivos de entrada (mouse/teclado) e bibliotecas necessárias para executar qualquer interface gráfica no Linux. Sem ele, nenhum gerenciador de janelas funciona.

### `i3-wm`
**Gerenciador de janelas i3**  
O i3 é um window manager do tipo *tiling* (ladrilho), que organiza automaticamente as janelas lado a lado, sem sobreposição. É leve, extremamente configurável via arquivo de texto (`~/.config/i3/config`) e ideal para quem busca produtividade com atalhos de teclado.

### `i3status`
**Gerador de status para a barra do i3**  
Programa que coleta informações do sistema (hora, bateria, uso de CPU, rede etc.) e as formata em uma linha de texto. O i3 lê essa saída e exibe na barra inferior. É utilizado principalmente com o painel i3bar, mas também pode alimentar o i3blocks.

### `i3lock`
**Tela de bloqueio minimalista**  
Simples bloqueador de tela que exibe um fundo sólido ou uma imagem. Pode ser acionado manualmente ou por atalhos configurados no i3.

### `xfce4-terminal`
**Emulador de terminal**  
Terminal padrão do ambiente XFCE, leve e com recursos como abas, transparência e suporte a fontes TrueType. No contexto do script, fornece uma interface de linha de comando moderna para o usuário.

### `suckless-tools`
**Coleção de ferramentas do projeto suckless (dmenu, slock, etc.)**  
Inclui:
- `dmenu`: lançador de aplicativos genérico, acionado por teclado; muito usado em scripts do i3 para abrir programas.
- `slock`: outro bloqueador de tela, ainda mais minimalista que o i3lock.
- `tabbed`, `wmname` e outros utilitários simples.

### `j4-dmenu-desktop`
**Lançador de aplicativos baseado em arquivos `.desktop`**  
Substituto mais rápido do `i3-dmenu-desktop`. Lê os atalhos do sistema (categorias .desktop) e os apresenta no dmenu para que o usuário digite o nome do programa desejado. Essencial para uma experiência de desktop integrada.

### `fzf`
**Fuzzy finder para terminal**  
Ferramenta interativa que filtra listas (arquivos, processos, histórico) em tempo real conforme o usuário digita. Pode ser integrada ao i3 ou a scripts para abrir arquivos rapidamente, por exemplo.

### `arandr`
**Interface gráfica para configuração de monitores (xrandr)**  
Permite ajustar resolução, orientação e posicionamento de múltiplos monitores visualmente, gerando scripts shell que podem ser adicionados ao i3 para aplicação automática no login.

### `xdotool`
**Automação de janelas e entrada (comandos sintéticos)**  
Simula pressionamentos de teclas, cliques, movimentos do mouse e manipula janelas (redimensionar, focar, mover). Útil para criar atalhos personalizados no i3 que interagem com aplicações específicas.

### `wmctrl`
**Controle de janelas via linha de comando**  
Lista janelas abertas, fecha, minimiza, maximiza ou altera o tamanho/posição delas. Complementa o xdotool, oferecendo uma interface mais direta para manipular janelas a partir de scripts.

### `ranger`
**Gerenciador de arquivos em terminal**  
Navegador de arquivos com visualização de prévias (imagens, texto), atalhos estilo Vim e interface de três colunas. Leve e extremamente configurável, perfeito para um fluxo de trabalho no terminal.

### `geany`
**IDE leve e editor de texto**  
Editor de texto com recursos de IDE: realce de sintaxe, dobramento de código, autocompletar e terminal integrado. Útil para editar arquivos de configuração, programar ou tomar notas sem abandonar o ambiente minimalista.

### `lxappearance`
**Configurador de aparência GTK**  
Ferramenta gráfica para alterar temas, ícones e fontes de aplicações GTK. Permite personalizar a aparência de programas como o gerenciador de arquivos, editor e terminal.

### `fonts-open-sans`
**Fonte Open Sans**  
Família tipográfica sem serifa, moderníssima e de alta legibilidade. Será usada como fonte padrão em barras de título, menus e terminais, conferindo um visual limpo.

### `fonts-inconsolata`
**Fonte Inconsolata**  
Fonte monoespaçada projetada para código e terminais. Muito legível, com distinção clara entre caracteres parecidos (ex.: `0` e `O`), ideal para o terminal e editor de texto.

### `arc-theme`
**Tema visual Arc**  
Conjunto de temas GTK (claro, escuro e escuro-transparente) com visual sóbrio e moderno. Aplica-se a janelas, menus e botões de todos os aplicativos GTK, unificando a experiência estética.

### `network-manager`
**Gerenciador de conexões de rede**  
Serviço que detecta, configura e alterna entre redes com e sem fio, VPNs e banda larga móvel. Inclui o ícone `nm-applet` e ferramentas como `nmcli` para controle via terminal. Essencial para manter a conectividade.

### `pipewire`
**Servidor multimídia moderno**  
Substituto do PulseAudio e JACK, lida com áudio, vídeo e fluxos de captura. No script, ele é o alicerce do som, oferecendo baixa latência e compatibilidade com aplicações antigas (via compatibilidade PulseAudio).

### `pipewire-audio`
**Meta-pacote de áudio do PipeWire**  
Garante a instalação dos componentes necessários para reprodução e captura de som via PipeWire, incluindo bibliotecas de cliente e plugins. Normalmente puxa também o `pipewire-pulse`, que substitui o servidor PulseAudio nativo.

### `wireplumber`
**Gerenciador de sessões para PipeWire**  
Responsável por política de áudio: decidir qual dispositivo usar, alternar automaticamente entre fones e alto-falantes, lidar com permissões e roteamento de fluxos. Essencial para um áudio que “simplesmente funciona”.

### `alsa-utils`
**Utilitários para o sistema de som ALSA**  
Inclui `alsamixer` (mixer de volume em terminal), `aplay` (reprodutor de amostras) e comandos para salvar/restaurar configurações de volume. Embora o PipeWire gerencie o áudio, muitas placas de som ainda dependem da camada ALSA no kernel.

### `pavucontrol`
**Controle de volume por fluxo (PulseAudio / PipeWire)**  
Interface gráfica que permite ajustar o volume de cada aplicação separadamente, escolher o dispositivo de saída/entrada e configurar microfones. Compatível tanto com PulseAudio quanto com o substituto PipeWire.

### `lightdm`
**Gerenciador de login (display manager)**  
Oferece a tela gráfica de boas-vindas onde o usuário digita as credenciais e seleciona o ambiente (i3). Executa com permissões de root e inicia a sessão gráfica após o login.

### `lightdm-gtk-greeter`
**Tema GTK para o LightDM**  
Define a aparência da tela de login: plano de fundo, ícones, campo de usuário/senha. Neste script, ele trabalha com o tema Arc para apresentar uma estética coerente desde o primeiro momento.

---

## Pacotes opcionais

### Painel de status
O script pergunta se o usuário prefere `i3blocks` ou `polybar`:

- **`i3blocks`**  
  **Painel de status modular e nativo do i3**  
  Funciona como um wrapper para o i3status: cada “bloco” é um script que produz um texto e pode responder a cliques (ex.: abrir calendário ao clicar na data). Consome muito pouca memória e é altamente customizável, bastando editar o arquivo de configuração.

- **`polybar`**  
  **Barra de status moderna e extremamente configurável**  
  Permite criar barras superiores/inferiores com inúmeros módulos (data, clima, volume, workspaces, ícones de sistema) e estilização avançada (fontes, cores, gradientes). É mais pesada que o i3blocks, mas oferece um visual mais sofisticado.

### Gerenciador de arquivos
Opções entre `pcmanfm` e `thunar`:

- **`pcmanfm`**  
  **Gerenciador de arquivos do LXDE**  
  Muito leve, rápido e com suporte a abas, montagem automática de unidades e visualização de miniaturas. Ideal para quem quer uma ferramenta gráfica sem comprometer a leveza do sistema.

- **`thunar`**  
  **Gerenciador de arquivos do XFCE**  
  Outro gerenciador leve, porém com funcionalidades adicionais como plugins (por exemplo, para extrair arquivos compactados diretamente), barra lateral com locais rápidos e uma interface madura.

### Gerenciador de papel de parede
Escolha entre `nitrogen` e `feh`:

- **`nitrogen`**  
  **Selecionador de papel de parede com interface gráfica**  
  Permite navegar visualmente por pastas de imagens, definir um wallpaper para cada monitor e salvar a configuração em um arquivo. O i3 pode então chamar `nitrogen --restore` no arquivo de configuração para aplicar o fundo automaticamente.

- **`feh`**  
  **Visualizador de imagens e definidor de fundo via terminal**  
  Extremamente poderoso e leve, usado principalmente em scripts. Para definir o papel de parede, basta executar `feh --bg-scale /caminho/da/imagem.jpg`. Pode também exibir slideshows e montar galerias.

