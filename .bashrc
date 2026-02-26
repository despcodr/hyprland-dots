gh-switch() {
    # Jalankan perintah switch bawaan gh
    gh auth switch
    
    # Ambil username yang sekarang aktif dari gh
    CURRENT_USER=$(gh api user -q .login)
    
    # Ambil email dari gh (opsional, atau bisa di-hardcode)
    # Di sini kita pakai format noreply github agar aman
    CURRENT_EMAIL="${CURRENT_USER}@users.noreply.github.com"

    # Set git config global sesuai akun yang baru dipilih
    git config --global user.name "$CURRENT_USER"
    git config --global user.email "$CURRENT_EMAIL"

    echo "✅ Git config updated to: $CURRENT_USER ($CURRENT_EMAIL)"

}


# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

source ~/.config/kitty/bash-colors.sh

hex_to_rgb() {
  local h=${1#"#"}
  printf "%d;%d;%d" 0x${h:0:2} 0x${h:2:2} 0x${h:4:2}
}

MATUGEN_PRIMARY_RGB=$(hex_to_rgb "$MATUGEN_PRIMARY_HEX")

# --- KONFIGURASI PS1 (2 Baris) ---
# Baris 1: Icon (Primary Color) + Path Full (Putih)
# Baris 2: Simbol prompt (Primary Color)

# \e[1;37m adalah kode untuk warna putih terang (bold white)
PS1="\n\[\e[38;2;${MATUGEN_PRIMARY_RGB}m\]\[\e[1;37m\]\w\[\e[0m\]\n"
PS1+="\[\e[38;2;${MATUGEN_PRIMARY_RGB}m\]❯ \[\e[0m\]"
