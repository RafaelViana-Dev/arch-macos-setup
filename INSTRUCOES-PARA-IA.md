# Instruções para Agente de IA — Replicar Ambiente Arch Linux (Hyprland + Estética macOS)

> **Para a IA que está lendo este arquivo:**  
> Esta pasta (`arch-macos-setup/`) contém o snapshot completo, limpo e portável do ambiente visual e das preferências de Arch Linux do usuário. Siga este guia passo a passo para recriar fielmente o mesmo ambiente em uma instalação limpa (ou existente) do Arch Linux, adaptando automaticamente para o hardware e nome de usuário da nova máquina.

---

## 1. Visão Geral do Ambiente Alvo

Este ambiente entrega um Arch Linux com estética inspirada no **macOS Tahoe**, totalmente em **Português do Brasil (pt-BR)** e teclado **ABNT2**, preservando escolhas específicas do usuário:

1. **Compositor:** `Hyprland` (configuração moderna em Lua: `config/hypr/hyprland.lua` + `config/hypr/macshell.lua`) com animações estilo mola macOS (`macOut`, `macIn`, `macSpring`), blur vidro fosco (`size=6`, `passes=3`, `vibrancy=0.20`), cantos arredondados (`10`) e bordas translúcidas.
2. **Shell / Barra / Dock / Spotlight / Lockscreen:** `MacShell v0.5.3` + `MacLock` em `Quickshell` (já incluídos em `config/quickshell/` com **tradução completa PT-BR** em `lang/pt.js` + `I18n.js`, logo do **Arch Linux** na barra superior, Dock com `hideMode: always` e estilo `blur`, barra altura `30`, escala manual `0.75`, e papel de parede `Monterey-dark.jpg` com pareamento claro `Monterey-light.jpg`).
3. **Terminal preservado:** `kitty` translúcido (`background_opacity 0.82`, `JetBrainsMono Nerd Font 11.0`, `window_padding_width 10`). **Não substitua** o `kitty.conf` nem altere sua opacidade.
4. **Tela de Login (SDDM):** `sddm` com `sddm-astronaut-theme` configurado no tema **`Themes/hyprland_kath.conf`** (`system/sddm-astronaut-theme/metadata.desktop` + `system/etc/sddm.conf.d/theme.conf.user`). **NÃO ative** `MacGreeter`/`greetd`.
5. **Temas GTK / Qt6 / Dolphin:**
   - GTK3/GTK4/libadwaita: `WhiteSur-Dark` (já incluído em `themes/`), botões semáforo à esquerda (`close,minimize,maximize:`), fonte `Inter 10` com `text-scaling-factor = 1.1`.
   - Qt6 / Dolphin: `qt6ct` + `Kvantum` (`WhiteSurDark`) + `WhiteSurDark.colors` (já incluídos em `config/Kvantum/`, `config/qt6ct/`, `config/kdeglobals`, `local/share/color-schemes/`).
6. **Ícones e Cursores:**
   - Ícones: `MacOS-Like-Dark` / `MacOS-Like-Light` (gerados dinamicamente na máquina nova via `https://github.com/Scrimas/MacOS-Like` para cobrir os apps instalados nela).
   - Cursores: `macOS` (`24px`, já incluído pronto em `local/share/icons/macOS`, origem: `https://github.com/ful1e5/apple_cursor`).
7. **Wallpapers:** 12 papéis de parede 4K estilo macOS (Monterey, Sonoma, Ventura, WhiteSur) já incluídos em `wallpapers/`, aplicados via `awww`.

---

## 2. Regras Obrigatórias de Segurança e Portabilidade (LEIA ANTES DE EXECUTAR)

1. **NUNCA copie `/etc/fstab`, `/etc/kernel/cmdline`, bootloader ou presets de `mkinitcpio` da máquina antiga.** Eles não existem aqui de propósito; mantenha os da nova instalação.
2. **Adapte drivers ao hardware do PC de destino:**
   - Verifique CPU (`lscpu`) e GPU (`lspci | grep -iE 'vga|3d|display'`).
   - **Intel:** `intel-ucode vulkan-intel intel-media-driver libva-intel-driver`
   - **AMD:** `amd-ucode mesa vulkan-radeon libva-mesa-driver`
   - **NVIDIA:** `nvidia-open` (ou `nvidia-dkms`) + adicione no `hyprland.lua` as variáveis Wayland/NVIDIA recomendadas pela wiki do Hyprland (`LIBVA_DRIVER_NAME=nvidia`, `NVD_BACKEND=direct`, etc., conforme versão atual do Hyprland).
   - **Áudio notebook moderno:** instale `sof-firmware` se necessário.
3. **Confirme rapidamente com o usuário (se ainda não tiver sido especificado no prompt):**
   - Deseja instalar **apenas a interface visual** (`packages/pacman-desktop-ui.txt`) ou **interface + todos os apps/ferramentas** (`packages/pacman-apps-tools.txt` + AUR `brave-bin`, `visual-studio-code-bin`)?
   - O teclado do novo computador é **ABNT2 (`br` / `abnt2`)** ou outro layout (ex.: `us`)?
4. **Caminhos portáveis (`__HOME__`):**
   - Os arquivos em `config/`, `home/` e `local/` usam `__HOME__` em vez de um caminho fixo de usuário. O script `./apply-configs.sh` substitui tudo automaticamente pelo `$HOME` real do usuário atual e recria todos os symlinks.
5. **Compatibilidade de versão do Hyprland / Qt6:**
   - Este setup usa `Hyprland >= 0.57` (`hyprland.lua`). Se uma versão futura do Hyprland mudar alguma sintaxe Lua, corrija mantendo o mesmo comportamento visual e atalhos.
   - Se o pacote oficial `quickshell` tiver mismatch de versão Qt no Arch (comum logo após upgrades de `qt6-base`), verifique `~/.local/state/macshell/MacShell.log` e, se falhar ao abrir, compile `quickshell-git` via AUR (`yay -S quickshell-git`) ou atualize com `sudo pacman -Syu`.

---

## 3. Passo a Passo de Execução (Fases 1 a 8)

### Fase 1 — Diagnóstico da Máquina Nova
Rode comandos de inspeção antes de alterar o sistema:
```bash
uname -a
lscpu | grep -E "Model name|Vendor ID"
lspci | grep -iE "vga|3d|display|audio|network"
df -h / /boot /home
systemctl list-unit-files --state=enabled --no-pager
```

### Fase 2 — Atualizar Sistema e Instalar Pacotes Oficiais
1. Atualize o Arch e instale os pacotes essenciais da interface (`packages/pacman-desktop-ui.txt`):
   ```bash
   sudo pacman -Syu
   grep -vE '^\s*(#|$)' packages/pacman-desktop-ui.txt | xargs sudo pacman -S --needed
   ```
2. Instale os drivers de CPU/GPU adequados ao hardware detectado na Fase 1 (use `packages/pacman-hardware-ref.txt` apenas como referência).
3. Se o usuário quiser também os aplicativos e utilitários que usa no dia a dia:
   ```bash
   grep -vE '^\s*(#|$)' packages/pacman-apps-tools.txt | xargs sudo pacman -S --needed
   ```

### Fase 3 — AUR (`yay`), Apps AUR e Flatpak (opcional conforme desejo do usuário)
1. Se `yay` não estiver instalado e o usuário quiser os pacotes de `packages/aur.txt`:
   ```bash
   sudo pacman -S --needed base-devel git
   git clone https://aur.archlinux.org/yay.git /tmp/yay
   (cd /tmp/yay && makepkg -si --noconfirm)
   rm -rf /tmp/yay
   ```
2. Instale os apps AUR desejados listados em `packages/aur.txt` (`brave-bin`, `visual-studio-code-bin`):
   ```bash
   yay -S --needed brave-bin visual-studio-code-bin
   ```
3. Se `flatpak` foi instalado, adicione o Flathub no escopo de usuário:
   ```bash
   flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
   ```

### Fase 4 — Tela de Login SDDM Astronaut (`Themes/hyprland_kath.conf`)
1. Clone o tema oficial do SDDM Astronaut:
   ```bash
   sudo rm -rf /usr/share/sddm/themes/sddm-astronaut-theme
   sudo git clone https://github.com/Keyitdev/sddm-astronaut-theme.git /usr/share/sddm/themes/sddm-astronaut-theme
   ```
2. Aplique o `metadata.desktop` configurado (`ConfigFile=Themes/hyprland_kath.conf`) e `/etc/sddm.conf.d/theme.conf.user`:
   ```bash
   sudo cp -a system/sddm-astronaut-theme/metadata.desktop /usr/share/sddm/themes/sddm-astronaut-theme/metadata.desktop
   sudo mkdir -p /etc/sddm.conf.d
   sudo cp -a system/etc/sddm.conf.d/theme.conf.user /etc/sddm.conf.d/theme.conf.user
   ```
   *(Confirme que `qt6-svg`, `qt6-virtualkeyboard` e `qt6-multimedia-ffmpeg` foram instalados na Fase 2 — são obrigatórios para o tema astronauta.)*
3. Desabilite outros display managers (como `gdm`, `lightdm`, `greetd`, `ly`) se houver, e habilite o `sddm`:
   ```bash
   sudo systemctl enable sddm.service
   ```

### Fase 5 — Idioma PT-BR, Teclado ABNT2, ZRAM e Serviços
1. Garanta que o locale `pt_BR.UTF-8` esteja ativo em `/etc/locale.gen` e `/etc/locale.conf`:
   ```bash
   sudo sed -i 's/^#\s*pt_BR\.UTF-8 UTF-8/pt_BR.UTF-8 UTF-8/' /etc/locale.gen
   sudo locale-gen
   sudo cp -a system/etc/locale.conf /etc/locale.conf
   ```
2. Aplique teclado console ABNT2 (pule ou ajuste se o teclado do novo PC não for ABNT2) e zram zstd:
   ```bash
   sudo cp -a system/etc/vconsole.conf /etc/vconsole.conf
   sudo cp -a system/etc/systemd/zram-generator.conf /etc/systemd/zram-generator.conf
   ```
3. Habilite os serviços essenciais (conforme `packages/services-enabled.txt`):
   ```bash
   sudo systemctl enable NetworkManager.service bluetooth.service power-profiles-daemon.service systemd-timesyncd.service
   # Opcionais (só se instalados):
   # sudo systemctl enable cups.service cronie.service
   ```

### Fase 6 — Aplicar Todas as Configurações do Usuário (`apply-configs.sh`)
Execute o script incluído nesta pasta (ele faz backup preventivo automático antes de sobrescrever):
```bash
chmod +x ./apply-configs.sh
./apply-configs.sh --rebuild-shaders
```
O script instala e configura automaticamente:
- `~/.config/hypr/` (`hyprland.lua`, `macshell.lua`, `hypridle.conf`, `hyprlock.conf`)
- `~/.config/kitty/kitty.conf` (translúcido `0.82` preservado)
- `~/.config/quickshell/MacShell` (v0.5.3 + tradução PT-BR completa) e `MacLock`
- `~/.config/macbar/`, `~/.config/macdock/`, `~/.config/macshell/`, `~/.config/hypr-macshell/`
- `~/.config/gtk-3.0/`, `~/.config/gtk-4.0/` (com symlinks WhiteSur-Dark), `~/.gtkrc-2.0`, `~/.config/nwg-look/`, `~/.config/xsettingsd/`
- `~/.config/Kvantum/` (`WhiteSurDark`), `~/.config/qt6ct/`, `~/.config/kdeglobals`, `~/.config/kcminputrc`, `~/.config/plasma-localerc`, `~/.config/dolphinrc`
- `~/.config/fontconfig/conf.d/75-apple-emoji.conf`
- `~/.themes/WhiteSur-*`, `~/.local/share/color-schemes/`, `~/.local/share/sounds/macshell/`, `~/.local/share/icons/macOS`, `~/Pictures/Wallpapers/`
- Recompila shaders `.qsb` para a versão exata de Qt6 da máquina nova e aplica `gsettings` (caso haja D-Bus gráfico).

> **Atenção se estiver rodando em TTY (sem sessão gráfica ativa):**  
> O `gsettings` na Fase 6 pode não aplicar sem D-Bus gráfico. Caso isso ocorra, execute `dbus-run-session -- sh -c '...'` ou rode os comandos `gsettings` (listados em `packages/gsettings.txt` e dentro de `apply-configs.sh`) assim que entrar no Hyprland.

### Fase 7 — Instalar e Gerar Ícones `MacOS-Like` (para os apps desta nova máquina)
O pacote de ícones `MacOS-Like-Dark` / `MacOS-Like-Light` não é copiado estaticamente de outra máquina porque ele gera ícones squircle personalizados para cada aplicativo instalado localmente:
```bash
rm -rf ~/.local/share/macos-like
git clone https://github.com/Scrimas/MacOS-Like.git ~/.local/share/macos-like
chmod +x ~/.local/share/macos-like/install.sh
ln -sfn "$HOME/.local/share/macos-like/install.sh" "$HOME/.local/bin/macos-like"
"$HOME/.local/bin/macos-like" install
```
*(Inspecione `~/.local/share/macos-like/README.md` ou `install.sh --help` caso a interface de CLI do projeto tenha mudado; o objetivo final é ter `~/.local/share/icons/MacOS-Like-Dark` e `~/.local/share/icons/MacOS-Like-Light` instalados.)*

- *(Opcional)* Se o usuário também quiser as variantes extras de cursor `macOS-White` ou `WhiteSur-cursors`:
  - `https://github.com/ful1e5/apple_cursor` (release `v2.0.1` ou mais recente)
  - `https://github.com/vinceliuice/WhiteSur-cursors`

### Fase 8 — Verificação Final e Ajustes Pós-Instalação
Antes de concluir, a IA deve validar:
1. Nenhum `__HOME__` residual nos arquivos aplicados:
   ```bash
   grep -rn "__HOME__" ~/.config/macbar ~/.config/macdock ~/.config/hypr ~/.gtkrc-2.0 ~/.local/share/macshell/state.env 2>/dev/null || echo "OK"
   ```
2. Symlinks saudáveis:
   ```bash
   ls -la ~/.local/bin/macshell-* ~/.local/bin/macos-like ~/.config/gtk-4.0/gtk.css ~/.local/share/themes/WhiteSur-Dark
   ```
3. Shaders presentes:
   ```bash
   ls -lh ~/.config/quickshell/MacShell/*.qsb ~/.config/macbar/*.qsb ~/.config/macdock/*.qsb
   ```
4. SDDM Astronaut válido:
   ```bash
   grep -E "Current=|ConfigFile=" /etc/sddm.conf.d/theme.conf.user /usr/share/sddm/themes/sddm-astronaut-theme/metadata.desktop
   ```
5. Monitores e escala: se o novo PC tiver tela HiDPI (ex.: 2K/4K em notebook), pergunte ao usuário se deseja ajustar `scale` em `~/.config/hypr/hyprland.lua` ou `barHeight`/`uiScaleManual` em `~/.config/macbar/settings.json` (ou via `SUPER + Z` → Barra de Menus).
6. Informe ao usuário que basta reiniciar (`reboot`) e selecionar **Hyprland** na tela de login do SDDM Astronaut!

---

## 4. Referência Rápida dos Arquivos Desta Pasta

| Caminho | Conteúdo |
|---|---|
| `README.md` | Guia rápido para o humano (com prompts prontos para colar na IA) |
| `INSTRUCOES-PARA-IA.md` | Este manual técnico completo para o agente de IA |
| `apply-configs.sh` | Script idempotente para aplicar dotfiles, temas, wallpapers, symlinks, shaders e gsettings |
| `packages/pacman-desktop-ui.txt` | Pacotes oficiais Arch da interface gráfica (hardware-agnóstico) |
| `packages/pacman-apps-tools.txt` | Aplicativos e utilitários do usuário nos repositórios oficiais |
| `packages/pacman-hardware-ref.txt` | Referência dos drivers da máquina original (adaptar ao novo PC!) |
| `packages/pacman-all-explicit.txt` | Exportação bruta completa de `pacman -Qqen` da máquina original |
| `packages/aur.txt` | Pacotes AUR usados (`yay`, `brave-bin`, `visual-studio-code-bin`) |
| `packages/services-enabled.txt` | Serviços `systemd` habilitados na máquina original |
| `packages/gsettings.txt` | Chaves `org.gnome.desktop.interface` (tema, cursor, fonte, `text-scaling-factor 1.1`) |
| `config/` | Configs limpas de Hyprland, MacShell PT-BR, MacLock, Kitty, GTK3/4, Qt6/Kvantum, Dolphin, Fontconfig |
| `config/legacy-fallback/` | Configs antigas (`waybar`, `wofi`, `mako`, `nwg-dock-hyprland`) guardadas só como reserva |
| `local/` | Scripts MacShell, sons da interface, color-schemes WhiteSur, cursor `macOS`, `nwg-look` |
| `themes/` | Temas GTK `WhiteSur-Dark` e `WhiteSur-Light` |
| `wallpapers/` | 12 papéis de parede 4K estilo macOS (Monterey, Sonoma, Ventura, WhiteSur) |
| `system/` | Arquivos portáveis de `/etc` (SDDM, `vconsole.conf`, `locale.conf`, `zram-generator.conf`) e `metadata.desktop` do SDDM Astronaut |
