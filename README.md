# Arch Linux macOS Setup (Hyprland + MacShell + SDDM Astronaut)

Esta pasta contém tudo o que define o seu ambiente visual e de uso no **Arch Linux**, já limpo (sem senhas, cookies, histórico ou tokens) e preparado para ser replicado em qualquer outro computador — seja manualmente ou pedindo para uma **IA no CLI** fazer tudo por você.

---

## Como levar para outro computador

Você tem duas formas simples:

1. **Arquivo único compactado:** copie `arch-macos-setup.tar.gz` para um pendrive, Google Drive ou outro PC e extraia na sua pasta pessoal (`~/`):
   ```bash
   tar -xzf arch-macos-setup.tar.gz -C ~
   ```
2. **Repositório GitHub (recomendado):** suba esta pasta `arch-macos-setup/` para um repositório no seu GitHub e, no novo Arch Linux, basta fazer `git clone`!

---

## Como pedir para a IA no CLI configurar o novo PC

Depois de instalar o Arch Linux básico no outro computador, copie/clone esta pasta para `~/arch-macos-setup`, abra sua IA no terminal (`agy`, Claude Code, Gemini CLI, etc.) e mande um dos prompts abaixo:

### Opção 1 — Replicar TUDO (interface + seus aplicativos)
> **Prompt pronto:**  
> `Quero deixar este Arch Linux igual ao meu setup salvo na pasta ~/arch-macos-setup. Leia ~/arch-macos-setup/INSTRUCOES-PARA-IA.md e siga todas as fases: instale a interface gráfica completa, os meus aplicativos (inclusive AUR), o SDDM Astronaut, os ícones MacOS-Like e aplique todas as configurações adaptando os drivers para o hardware deste computador.`

### Opção 2 — Replicar APENAS a interface visual (sem Brave/VS Code/apps extras)
> **Prompt pronto:**  
> `Quero replicar apenas a interface visual do meu Arch Linux seguindo ~/arch-macos-setup/INSTRUCOES-PARA-IA.md. Instale apenas os pacotes de interface (pacman-desktop-ui.txt + drivers deste hardware), configure o SDDM Astronaut, rode o apply-configs.sh e instale os ícones MacOS-Like.`

---

## O que está salvo aqui

- **Interface Hyprland (`hyprland.lua`):** animações estilo macOS, blur vidro fosco, cantos arredondados, atalhos e teclado ABNT2.
- **MacShell v0.5.3 + MacLock (Quickshell):** já traduzido para **Português (PT-BR)**, logo do Arch Linux na barra, Dock ocultável (`always`), Central de Controle, Spotlight, sons de interface e shaders Liquid Glass.
- **Terminal Kitty:** configuração translúcida (`0.82`) com `JetBrainsMono Nerd Font 11` preservada.
- **Temas e visual de aplicativos:** `WhiteSur-Dark` / `WhiteSur-Light` (GTK3/GTK4), `Kvantum WhiteSurDark` + `qt6ct` (Dolphin/Qt6), cursor `macOS` (`24px`), `text-scaling-factor 1.1` e 12 papéis de parede 4K (Monterey, Sonoma, Ventura, WhiteSur).
- **Tela de login:** configuração do `sddm-astronaut-theme` (`Themes/hyprland_kath.conf`).
- **Listas completas de pacotes e serviços:** em `packages/` (separados entre interface, apps/ferramentas, AUR e referência de hardware).
- **Script automático:** `./apply-configs.sh` (cria backup preventivo, corrige caminhos `$HOME`, recria symlinks, recompila shaders Qt6 e aplica `gsettings`).

---

## Principais atalhos do ambiente

| Atalho | Ação |
|---|---|
| `SUPER + Q` | Abrir terminal Kitty |
| `SUPER + E` | Abrir Dolphin (arquivos) |
| `SUPER + Space` ou `SUPER + R` | Abrir Spotlight |
| `SUPER + V` | Histórico da área de transferência |
| `SUPER + .` | Seletor de Emojis |
| `SUPER + Z` | Ajustes do Sistema (MacShell) |
| `CTRL + ALT + W` | Seletor de Wallpapers |
| `SUPER + L` | Bloquear tela (MacLock) |
| `Print` / `CTRL + SHIFT + S` | Captura de tela de região |
| `SUPER + F` | Tela 100% cheia mantendo topo do app (abas/endereço do Brave) |
| `SUPER + SHIFT + F` | Maximizar janela (mantém barra superior do sistema) |
| `SUPER + CTRL + F` | Tela cheia real tipo `F11` (ideal para vídeos/jogos) |
| `SUPER + C` | Fechar janela ativa |
