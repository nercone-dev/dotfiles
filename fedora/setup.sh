set -e

sudo echo "sudo ok"

section_start () {
    printf "\033[90m> %s\033[39m\n" "$1"
}


section_start "dnf"

sudo dnf install -y https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm       # rpmfusion:    free
sudo dnf install -y https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm # rpmfusion: nonfree

sudo /usr/bin/dnf install -y zsh
sudo /usr/bin/chsh -s /usr/bin/zsh $USER

sudo /usr/bin/dnf install -y curl tree htop btop fastfetch libvirt ffmpeg
sudo /usr/bin/systemctl enable --now libvirtd

sudo /usr/bin/dnf install -y git gh make cmake clang llvm lld ninja wasi-libc-devel wasi-libc-static radare2

sudo /usr/bin/dnf install -y vim neovim nano

sudo /usr/bin/dnf install -y nmap openssl gnupg2 pinentry

sudo /usr/bin/dnf install -y zip tar xz gzip 7zip woff2 woff2-tools libjxl-utils

sudo /usr/bin/dnf install -y firefox thunderbird # Firefox!!!
sudo /usr/bin/dnf install -y w3m elinks

sudo /usr/bin/dnf install -y agda

sudo /usr/bin/dnf install -y tuned
sudo /usr/bin/systemctl enable --now tuned

#sudo /usr/bin/dnf install -y cockpit
#sudo /usr/bin/systemctl enable --now cockpit.socket

section_start "homebrew"

NONINTERACTIVE=1 /bin/bash -c "$(/usr/bin/curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

/home/linuxbrew/.linuxbrew/bin/brew install -y curl tree htop btop fastfetch ipatool qemu wakeonlan ffmpeg

/home/linuxbrew/.linuxbrew/bin/brew install -y git gh make cmake llvm lld ninja wasi-libc wasi-runtimes radare2

/home/linuxbrew/.linuxbrew/bin/brew install -y vim neovim nano

/home/linuxbrew/.linuxbrew/bin/brew install -y nmap osv-scanner openssl@3 openssl@4 gnupg pinentry

/home/linuxbrew/.linuxbrew/bin/brew install -y zip xz gzip sevenzip woff2 jpeg-xl

/home/linuxbrew/.linuxbrew/bin/brew install -y w3m felinks chawan

/home/linuxbrew/.linuxbrew/bin/brew install -y agda


section_start "openjdk"

sudo /usr/bin/dnf install -y java-1.8.0-openjdk-devel java-11-openjdk-devel java-17-openjdk-devel java-21-openjdk-devel java-25-openjdk-devel


section_start "oh-my-zsh"

/bin/sh -c "$(/usr/bin/curl --proto '=https' --tlsv1.2 -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended


section_start "rust"

/usr/bin/curl --proto '=https' --tlsv1.2 --proto '=https' --tlsv1.2 -fsSLf https://sh.rustup.rs | /bin/sh -s -- -y

"$HOME/.cargo/bin/rustup" target add aarch64-apple-darwin
"$HOME/.cargo/bin/rustup" target add aarch64-apple-ios
"$HOME/.cargo/bin/rustup" target add aarch64-apple-ios-macabi
"$HOME/.cargo/bin/rustup" target add aarch64-linux-android
"$HOME/.cargo/bin/rustup" target add aarch64-pc-windows-msvc
"$HOME/.cargo/bin/rustup" target add aarch64-unknown-freebsd
"$HOME/.cargo/bin/rustup" target add aarch64-unknown-linux-gnu
"$HOME/.cargo/bin/rustup" target add aarch64-unknown-linux-musl
"$HOME/.cargo/bin/rustup" target add riscv64gc-unknown-linux-gnu
"$HOME/.cargo/bin/rustup" target add riscv64gc-unknown-linux-musl
"$HOME/.cargo/bin/rustup" target add wasm32-wasip1
"$HOME/.cargo/bin/rustup" target add wasm32-wasip2
"$HOME/.cargo/bin/rustup" target add x86_64-apple-darwin
"$HOME/.cargo/bin/rustup" target add x86_64-apple-ios
"$HOME/.cargo/bin/rustup" target add x86_64-apple-ios-macabi
"$HOME/.cargo/bin/rustup" target add x86_64-linux-android
"$HOME/.cargo/bin/rustup" target add x86_64-pc-windows-msvc
"$HOME/.cargo/bin/rustup" target add x86_64-unknown-freebsd
"$HOME/.cargo/bin/rustup" target add x86_64-unknown-linux-gnu
"$HOME/.cargo/bin/rustup" target add x86_64-unknown-linux-musl
"$HOME/.cargo/bin/rustup" target add x86_64-unknown-netbsd


section_start "uv"

/usr/bin/curl --proto '=https' --tlsv1.2 -fsSL https://astral.sh/uv/install.sh | /bin/sh

"$HOME/.local/bin/uv" python install 3.8
"$HOME/.local/bin/uv" python install 3.9
"$HOME/.local/bin/uv" python install 3.10
"$HOME/.local/bin/uv" python install 3.11
"$HOME/.local/bin/uv" python install 3.12
"$HOME/.local/bin/uv" python install 3.13
"$HOME/.local/bin/uv" python install 3.14 --default
"$HOME/.local/bin/uv" python install 3.15


section_start "grub"

sudo /usr/bin/sed -i -E 's/(GRUB_CMDLINE_LINUX="[^"]*)\brhgb quiet\b\s*/\1/' /etc/default/grub
sudo /usr/bin/sed -i -E 's/(GRUB_CMDLINE_LINUX=")\s+/\1/; s/\s+(")/\1/' /etc/default/grub

if grep -q '^GRUB_TERMINAL_OUTPUT=' /etc/default/grub; then
    sudo /usr/bin/sed -i 's/^GRUB_TERMINAL_OUTPUT=.*/GRUB_TERMINAL_OUTPUT="gfxterm"/' /etc/default/grub
else
    echo 'GRUB_TERMINAL_OUTPUT="gfxterm"' | sudo tee -a /etc/default/grub
fi

if grep -q '^GRUB_GFXMODE=' /etc/default/grub; then
    sudo /usr/bin/sed -i 's/^GRUB_GFXMODE=.*/GRUB_GFXMODE=3440x1440x32/' /etc/default/grub
else
    echo 'GRUB_GFXMODE=3440x1440x32' | sudo tee -a /etc/default/grub
fi

if grep -q '^GRUB_GFXPAYLOAD_LINUX=' /etc/default/grub; then
    sudo /usr/bin/sed -i 's/^GRUB_GFXPAYLOAD_LINUX=.*/GRUB_GFXPAYLOAD_LINUX=keep/' /etc/default/grub
else
    echo 'GRUB_GFXPAYLOAD_LINUX=keep' | sudo tee -a /etc/default/grub
fi

sudo grub2-mkconfig -o /boot/grub2/grub.cfg


section_start "git"

git config --global user.name       "nercone-dev"
git config --global user.email      "nercone@nercone.dev"
git config --global user.signingkey "7BC086D91FD47610"

git config --global commit.gpgsign "true"
git config --global    tag.gpgsign "true"

git config --global pull.rebase "true"

git config --global url."git@github.com:".insteadOf "https://github.com/"


section_start "lean"

curl --proto '=https' --tlsv1.2 -fsSL https://elan.lean-lang.org/elan-init.sh | sh -s -- -y


section_start "fonts"

NERCONE_FONTS_TMP="$(/usr/bin/mktemp -d -p /var/tmp)"
for family in NerconeSans NerconeSerif NerconeMono; do
    /usr/bin/curl --proto '=https' --tlsv1.2 -fSL "https://github.com/nercone-dev/fonts/releases/latest/download/$family.tar.xz" -o "$NERCONE_FONTS_TMP/$family.tar.xz"
    /usr/bin/tar -xJf "$NERCONE_FONTS_TMP/$family.tar.xz" -C "$NERCONE_FONTS_TMP" --wildcards '*/Desktop/TTF/*-Variable*.ttf'
done
sudo /usr/bin/install -d -m 755 /usr/local/share/fonts/nercone
sudo /usr/bin/install -m 644 "$NERCONE_FONTS_TMP"/Nercone*/Desktop/TTF/Nercone*-Variable*.ttf /usr/local/share/fonts/nercone/
/bin/rm -rf "$NERCONE_FONTS_TMP"
sudo /usr/sbin/restorecon -R /usr/local/share/fonts/nercone
sudo /usr/bin/install -m 644 fedora/fonts.conf /etc/fonts/conf.d/65-nercone.conf
sudo /usr/bin/fc-cache -f


section_start "kmscon"

sudo /bin/cp fedora/kmscon.conf /etc/kmscon/kmscon.conf
sudo /usr/bin/dnf install -y kmscon-freetype


section_start "bootvine"

sudo /usr/bin/dnf install -y pkgconf-pkg-config dbus-devel systemd-devel

CC=clang RUSTFLAGS="-C linker=clang" "$HOME/.cargo/bin/cargo" install --locked bootvine
"$HOME/.cargo/bin/bootvine" install
"$HOME/.cargo/bin/cargo" uninstall bootvine
sudo /usr/sbin/restorecon -R /usr/bin/bootvine /usr/lib/systemd/system/bootvine.service /usr/lib/systemd/system/bootvine-shutdown.service /usr/lib/systemd/system/systemd-hibernate-resume.service.d


section_start "agents.md"

mkdir -p $HOME/.agents
curl --proto '=https' --tlsv1.2 -fSLo /Users/nercone/.agents/AGENTS.md https://gist.githubusercontent.com/nercone-dev/539b527efa7b9271e7b299de3826673d/raw/630c43073b746bd3ae3d9496f3a6a1ea5c4e8346/AGENTS.md

mkdir -p $HOME/.claude
ln -s /Users/nercone/.agents/AGENTS.md /Users/nercone/.claude/CLAUDE.md


section_start "tools"

mkdir -p $HOME/.local/bin
/bin/cp tools/* $HOME/.local/bin/


section_start "zsh"

/bin/cp $HOME/.zshrc $HOME/.zshrc.bak
/bin/cp fedora/.zshrc $HOME/.zshrc

zsh -l
