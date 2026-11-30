set -l flatpak_apps \
    "firefox:org.mozilla.firefox" \
    "telegram:org.telegram.desktop" \
    "flatseal:com.github.tchx84.Flatseal" \
    "libreoffice:org.libreoffice.LibreOffice" \
    "papers:org.gnome.Papers" \
    "qownnotes:org.qownnotes.QOwnNotes" \
    "localsend:org.localsend.localsend_app" \
    "kdenlive:org.kde.kdenlive" \
    "chromium:io.github.ungoogled_software.ungoogled_chromium --disable-gpu"

if test "$PORTPROTON" = "true"
    set -a flatpak_apps "portproton:ru.linux_gaming.PortProton"
end

for pair in $flatpak_apps
    set -l parts (string split ':' $pair)
    alias $parts[1] "flatpak run $parts[2]"
end
