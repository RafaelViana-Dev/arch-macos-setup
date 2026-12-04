#!/usr/bin/env bash
# Aplica todas as configurações visuais e de usuário da pasta arch-macos-setup
# de forma segura, idempotente e independente do nome de usuário ($HOME).
#
# Uso:
#   ./apply-configs.sh                  # aplica configs de usuário (sem sudo)
#   ./apply-configs.sh --rebuild-shaders # força recompilação dos shaders Qt6 (.qsb)
#   ./apply-configs.sh --with-system     # também aplica configs de /etc e SDDM (pede sudo)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REBUILD_SHADERS=false
WITH_SYSTEM=false

for arg in "$@"; do
    case "${arg}" in
        --rebuild-shaders) REBUILD_SHADERS=true ;;
        --with-system)     WITH_SYSTEM=true ;;
        -h|--help)
            sed -n '2,9p' "$0"
            exit 0
            ;;
        *)
            echo "Opção desconhecida: ${arg}" >&2
            exit 1
            ;;
    esac
done

BACKUP_DIR="${HOME}/backup-pre-arch-macos-setup-$(date +%Y%m%d-%H%M%S)"
echo "==> Criando backup preventivo de configs existentes em: ${BACKUP_DIR}"
mkdir -p "${BACKUP_DIR}"
for item in \
    .config/hypr .config/hypr-macshell .config/kitty .config/quickshell \
    .config/macbar .config/macdock .config/macshell .config/macwidgets \
    .config/gtk-3.0 .config/gtk-4.0 .config/Kvantum .config/qt6ct \
    .config/nwg-look .config/xsettingsd .config/fontconfig \
    .config/kdeglobals .config/kcminputrc .config/plasma-localerc .config/dolphinrc \
    .gtkrc-2.0; do
    if [ -e "${HOME}/${item}" ] || [ -L "${HOME}/${item}" ]; then
        mkdir -p "${BACKUP_DIR}/$(dirname "${item}")"
        cp -a "${HOME}/${item}" "${BACKUP_DIR}/${item}"
    fi
done

echo "==> Criando diretórios base em ${HOME}"
mkdir -p \
    "${HOME}/.config" \
    "${HOME}/.local/bin" \
    "${HOME}/.local/share/applications" \
    "${HOME}/.local/share/color-schemes" \
    "${HOME}/.local/share/icons" \
    "${HOME}/.local/share/macshell" \
    "${HOME}/.local/share/nwg-look" \
    "${HOME}/.local/share/sounds" \
    "${HOME}/.local/share/themes" \
    "${HOME}/.themes" \
    "${HOME}/Pictures/Wallpapers" \
    "${HOME}/Pictures/Screenshots"

echo "==> Copiando configurações para ~/.config"
for d in \
    hypr hypr-macshell kitty quickshell macbar macdock macshell \
    macwidgets macos-like gtk-3.0 gtk-4.0 Kvantum qt6ct nwg-look \
    xsettingsd fontconfig; do
    if [ -d "${SCRIPT_DIR}/config/${d}" ]; then
        rm -rf "${HOME}/.config/${d}"
        cp -a "${SCRIPT_DIR}/config/${d}" "${HOME}/.config/${d}"
    fi
done

for f in kdeglobals kcminputrc plasma-localerc dolphinrc; do
    if [ -f "${SCRIPT_DIR}/config/${f}" ]; then
        cp -a "${SCRIPT_DIR}/config/${f}" "${HOME}/.config/${f}"
    fi
done

echo "==> Copiando scripts, sons, esquemas de cores e cursor macOS para ~/.local"
if [ -f "${SCRIPT_DIR}/local/bin/gnome-theme-switcher" ]; then
    cp -a "${SCRIPT_DIR}/local/bin/gnome-theme-switcher" "${HOME}/.local/bin/"
    chmod +x "${HOME}/.local/bin/gnome-theme-switcher"
fi

for d in macshell color-schemes sounds nwg-look; do
    if [ -d "${SCRIPT_DIR}/local/share/${d}" ]; then
        rm -rf "${HOME}/.local/share/${d}"
        cp -a "${SCRIPT_DIR}/local/share/${d}" "${HOME}/.local/share/${d}"
    fi
done

if [ -d "${SCRIPT_DIR}/local/share/applications" ]; then
    cp -a "${SCRIPT_DIR}/local/share/applications/." "${HOME}/.local/share/applications/"
fi

for d in default macOS; do
    if [ -d "${SCRIPT_DIR}/local/share/icons/${d}" ]; then
        rm -rf "${HOME}/.local/share/icons/${d}"
        cp -a "${SCRIPT_DIR}/local/share/icons/${d}" "${HOME}/.local/share/icons/${d}"
    fi
done

echo "==> Copiando temas WhiteSur e papéis de parede 4K"
cp -a "${SCRIPT_DIR}/themes/." "${HOME}/.themes/"
cp -a "${SCRIPT_DIR}/wallpapers/." "${HOME}/Pictures/Wallpapers/"

echo "==> Recriando symlinks portáveis com \$HOME=${HOME}"
ln -sfn "${HOME}/.themes/WhiteSur-Dark"  "${HOME}/.local/share/themes/WhiteSur-Dark"
ln -sfn "${HOME}/.themes/WhiteSur-Light" "${HOME}/.local/share/themes/WhiteSur-Light"

ln -sfn "${HOME}/.local/share/themes/WhiteSur-Dark/gtk-4.0/assets"       "${HOME}/.config/gtk-4.0/assets"
ln -sfn "${HOME}/.local/share/themes/WhiteSur-Dark/gtk-4.0/gtk.css"      "${HOME}/.config/gtk-4.0/gtk.css"
ln -sfn "${HOME}/.local/share/themes/WhiteSur-Dark/gtk-4.0/gtk-dark.css" "${HOME}/.config/gtk-4.0/gtk-dark.css"

for bin_name in macshell-greeter-sync macshell-install macshell-installer macshell-start macshell-update; do
    if [ -f "${HOME}/.local/share/macshell/bin/${bin_name}" ]; then
        chmod +x "${HOME}/.local/share/macshell/bin/${bin_name}"
        ln -sfn "${HOME}/.local/share/macshell/bin/${bin_name}" "${HOME}/.local/bin/${bin_name}"
    fi
done

if [ -f "${HOME}/.local/share/macos-like/install.sh" ]; then
    ln -sfn "${HOME}/.local/share/macos-like/install.sh" "${HOME}/.local/bin/macos-like"
fi

echo "==> Aplicando .gtkrc-2.0 e ajustando PATH no .bashrc/.bash_profile"
if [ -f "${SCRIPT_DIR}/home/.gtkrc-2.0" ]; then
    cp -a "${SCRIPT_DIR}/home/.gtkrc-2.0" "${HOME}/.gtkrc-2.0"
fi

for rc in .bashrc .bash_profile; do
    if [ ! -f "${HOME}/${rc}" ] && [ -f "${SCRIPT_DIR}/home/${rc}" ]; then
        cp -a "${SCRIPT_DIR}/home/${rc}" "${HOME}/${rc}"
    elif [ -f "${HOME}/${rc}" ] && ! grep -q '\.local/bin' "${HOME}/${rc}"; then
        printf '\n# Local user binaries (MacShell / macos-like / CLI tools)\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "${HOME}/${rc}"
    fi
done

echo "==> Substituindo __HOME__ pelo diretório real (${HOME})"
for f in \
    "${HOME}/.config/macbar/settings.json" \
    "${HOME}/.config/macdock/settings.json" \
    "${HOME}/.config/hypr/hypridle.conf" \
    "${HOME}/.config/hypr/hyprpaper.conf" \
    "${HOME}/.gtkrc-2.0" \
    "${HOME}/.local/share/macshell/state.env" \
    "${HOME}/.local/share/applications/macshell-installer.desktop"; do
    if [ -f "${f}" ]; then
        sed -i "s|__HOME__|${HOME}|g" "${f}"
    fi
done

# Garantir permissão de execução nos scripts auxiliares
chmod +x "${HOME}/.config/quickshell/MacLock/"*.sh 2>/dev/null || true
chmod +x "${HOME}/.config/quickshell/MacShell/assets/"*.sh 2>/dev/null || true
chmod +x "${HOME}/.config/hypr-macshell/scripts/"*.sh 2>/dev/null || true

# Recompilar shaders Qt6 se solicitado ou se algum .qsb estiver ausente
QSB_BIN=""
for cand in qsb qsb6 qsb-qt6 /usr/lib/qt6/bin/qsb /usr/lib64/qt6/bin/qsb; do
    if command -v "${cand}" >/dev/null 2>&1; then
        QSB_BIN="${cand}"
        break
    fi
done

if [ -n "${QSB_BIN}" ]; then
    echo "==> Verificando shaders Qt6 (.qsb) com ${QSB_BIN}"
    for shader_dir in "${HOME}/.config/quickshell/MacShell" "${HOME}/.config/quickshell/MacLock"; do
        for frag in "${shader_dir}"/*.frag; do
            [ -f "${frag}" ] || continue
            if [ "${REBUILD_SHADERS}" = true ] || [ ! -f "${frag}.qsb" ]; then
                tmp_qsb="$(mktemp)"
                if "${QSB_BIN}" --qt6 -o "${tmp_qsb}" "${frag}" >/dev/null 2>&1; then
                    mv "${tmp_qsb}" "${frag}.qsb"
                else
                    rm -f "${tmp_qsb}"
                    echo "   [aviso] não foi possível compilar $(basename "${frag}")"
                fi
            fi
        done
    done
    # Sincronizar shaders usados em macbar/macdock
    [ -f "${HOME}/.config/quickshell/MacShell/liquidglass.frag.qsb" ] && \
        cp -f "${HOME}/.config/quickshell/MacShell/liquidglass.frag.qsb" "${HOME}/.config/macbar/liquidglass.frag.qsb" && \
        cp -f "${HOME}/.config/quickshell/MacShell/liquidglass.frag.qsb" "${HOME}/.config/macdock/liquidglass.frag.qsb" || true
fi

# Aplicar gsettings GTK se houver sessão D-Bus ativa
if command -v gsettings >/dev/null 2>&1 && [ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
    echo "==> Aplicando preferências GTK (gsettings)"
    gsettings set org.gnome.desktop.interface gtk-theme 'WhiteSur-Dark' || true
    gsettings set org.gnome.desktop.interface icon-theme 'MacOS-Like-Dark' || true
    gsettings set org.gnome.desktop.interface cursor-theme 'macOS' || true
    gsettings set org.gnome.desktop.interface cursor-size 24 || true
    gsettings set org.gnome.desktop.interface font-name 'Inter 10' || true
    gsettings set org.gnome.desktop.interface document-font-name 'Inter 10' || true
    gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font 11' || true
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' || true
    gsettings set org.gnome.desktop.interface text-scaling-factor 1.1 || true
    gsettings set org.gnome.desktop.interface font-hinting 'slight' || true
    gsettings set org.gnome.desktop.interface font-antialiasing 'grayscale' || true
    gsettings set org.gnome.desktop.interface font-rgba-order 'rgb' || true
else
    echo "==> [nota] Sem D-Bus gráfico ativo agora; após entrar no Hyprland, rode nwg-look ou aplique gsettings."
fi

if command -v fc-cache >/dev/null 2>&1; then
    echo "==> Atualizando cache de fontes (fc-cache)"
    fc-cache -f >/dev/null 2>&1 || true
fi

if [ "${WITH_SYSTEM}" = true ]; then
    echo "==> Aplicando configurações de sistema (/etc e SDDM) com sudo"
    sudo mkdir -p /etc/sddm.conf.d
    sudo cp -a "${SCRIPT_DIR}/system/etc/sddm.conf.d/theme.conf.user" /etc/sddm.conf.d/theme.conf.user
    sudo cp -a "${SCRIPT_DIR}/system/etc/vconsole.conf" /etc/vconsole.conf
    sudo cp -a "${SCRIPT_DIR}/system/etc/systemd/zram-generator.conf" /etc/systemd/zram-generator.conf
    if [ -d /usr/share/sddm/themes/sddm-astronaut-theme ]; then
        sudo cp -a "${SCRIPT_DIR}/system/sddm-astronaut-theme/metadata.desktop" \
            /usr/share/sddm/themes/sddm-astronaut-theme/metadata.desktop
    else
        echo "   [aviso] /usr/share/sddm/themes/sddm-astronaut-theme ainda não foi clonado!"
    fi
fi

echo ""
echo "Concluído! Próximos passos recomendados:"
echo "  1. Se ainda não instalou os ícones MacOS-Like, clone https://github.com/Scrimas/MacOS-Like e rode o instalador."
echo "  2. Reinicie o SDDM / faça login no Hyprland."
