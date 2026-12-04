<div align="center">

# 🍎 Arch Linux macOS Setup

**Hyprland + MacShell (Quickshell) + SDDM Astronaut + WhiteSur**

Um ambiente Arch Linux completo, limpo e pronto para ser replicado em qualquer máquina — manualmente ou com ajuda de uma IA no terminal.

![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)
![Wayland](https://img.shields.io/badge/Wayland-FFBC00?style=for-the-badge&logo=wayland&logoColor=black)
![License](https://img.shields.io/github/license/RafaelViana-Dev/arch-macos-setup?style=for-the-badge)

<br>

![Desktop Preview](assets/desktop.png)

</div>

---

## 📸 Screenshots das Funções

### Dock (Liquid Glass)
![Dock Liquid Glass](assets/dock.png)

| Central de Controle | Busca Spotlight |
| :---: | :---: |
| ![Central de Controle](assets/control-center.png) | ![Spotlight](assets/spotlight.png) |

| Ajustes do Sistema | Seletor de Wallpapers 4K |
| :---: | :---: |
| ![Ajustes do Sistema](assets/settings.png) | ![Papéis de Parede](assets/wallpapers.png) |

---

## ✨ O que está incluído

- **Compositor Hyprland (`hyprland.lua`):** animações fluidas estilo macOS, blur vidro fosco, cantos arredondados, atalhos produtivos e layout ABNT2.
- **MacShell v0.5.3 + MacLock (Quickshell):** traduzido para **Português (PT-BR)**, logo do Arch Linux na barra superior, Dock ocultável (`always`), Central de Controle, Spotlight, sons de interface e shaders *Liquid Glass*.
- **Terminal Kitty:** configuração translúcida (`0.82`) com `JetBrainsMono Nerd Font 11`.
- **Temas e visual de aplicativos:** `WhiteSur-Dark` / `WhiteSur-Light` (GTK3/GTK4), `Kvantum WhiteSurDark` + `qt6ct` (Dolphin/Qt6), cursor `macOS` (`24px`), `text-scaling-factor 1.1` e **12 papéis de parede 4K** (Monterey, Sonoma, Ventura, WhiteSur).
- **Tela de login (SDDM):** configuração do `sddm-astronaut-theme` (`Themes/hyprland_kath.conf`).
- **Listas de pacotes e serviços (`packages/`):** separados entre interface gráfica, aplicativos/ferramentas, pacotes AUR e referência de hardware.
- **Script automático (`./apply-configs.sh`):** cria backup preventivo, corrige caminhos `$HOME`, recria symlinks, recompila shaders Qt6 e aplica `gsettings`.

---

## 📁 Estrutura do Repositório

```text
arch-macos-setup/
├── apply-configs.sh        # Script principal para aplicar dotfiles e temas
├── INSTRUCOES-PARA-IA.md   # Guia passo a passo para replicação via IA
├── assets/                 # Capturas de tela do ambiente
├── config/                 # Configurações (~/.config: hypr, kitty, quickshell, qt6ct, etc.)
├── home/                   # Arquivos da pasta pessoal (~/.bashrc, ~/.zshrc, etc.)
├── local/                  # Dados locais (~/.local/share)
├── packages/               # Listas de pacotes (pacman, AUR, interface e hardware)
├── system/                 # Configurações de sistema (SDDM, etc.)
├── themes/                 # Temas GTK/Kvantum/ícones
└── wallpapers/             # 12 papéis de parede 4K estilo macOS
```

---

## 🚀 Como replicar em outro computador

### 1. Clone o repositório

```bash
git clone https://github.com/RafaelViana-Dev/arch-macos-setup.git ~/arch-macos-setup
cd ~/arch-macos-setup
```

### 2. Escolha como instalar

#### 🤖 Opção A — Pedir para uma IA no CLI fazer tudo (Recomendado)

Depois de instalar o Arch Linux básico no outro computador, abra sua IA no terminal (`agy`, Claude Code, Gemini CLI, etc.) e envie um dos prompts abaixo:

- **Replicar TUDO (interface + aplicativos):**
  > `Quero deixar este Arch Linux igual ao meu setup salvo na pasta ~/arch-macos-setup. Leia ~/arch-macos-setup/INSTRUCOES-PARA-IA.md e siga todas as fases: instale a interface gráfica completa, os meus aplicativos (inclusive AUR), o SDDM Astronaut, os ícones MacOS-Like e aplique todas as configurações adaptando os drivers para o hardware deste computador.`

- **Replicar APENAS a interface visual (sem apps extras):**
  > `Quero replicar apenas a interface visual do meu Arch Linux seguindo ~/arch-macos-setup/INSTRUCOES-PARA-IA.md. Instale apenas os pacotes de interface (pacman-desktop-ui.txt + drivers deste hardware), configure o SDDM Astronaut, rode o apply-configs.sh e instale os ícones MacOS-Like.`

#### ⚡ Opção B — Aplicar configurações manualmente

Se os pacotes base já estiverem instalados, basta executar o script de aplicação:

```bash
chmod +x apply-configs.sh
./apply-configs.sh
```

---

## ⌨️ Principais Atalhos

| Atalho | Ação |
|---|---|
| `SUPER + Q` | Abrir terminal Kitty |
| `SUPER + E` | Abrir Dolphin (gerenciador de arquivos) |
| `SUPER + Space` ou `SUPER + R` | Abrir Spotlight |
| `SUPER + V` | Histórico da área de transferência |
| `SUPER + .` | Seletor de Emojis |
| `SUPER + Z` | Ajustes do Sistema (MacShell) |
| `CTRL + ALT + W` | Seletor de Wallpapers |
| `SUPER + L` | Bloquear tela (MacLock) |
| `Print` / `CTRL + SHIFT + S` | Captura de tela de região |
| `SUPER + F` | Tela cheia mantendo topo do app (abas/endereço do navegador) |
| `SUPER + SHIFT + F` | Maximizar janela (mantém barra superior do sistema) |
| `SUPER + CTRL + F` | Tela cheia real tipo `F11` (ideal para vídeos/jogos) |
| `SUPER + C` | Fechar janela ativa |

---

## 📜 Licença

Distribuído sob a licença **MIT**. Veja [LICENSE](LICENSE) para mais informações.
