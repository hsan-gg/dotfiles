if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Remove the default greeting message
set -g fish_greeting ""

# Environment Variables (-gx exports globally)
set -gx EDITOR nvim
set -gx PATH $HOME/.local/bin $PATH

# Abbreviations (Text snippets that expand when you press space)
abbr gs "git status"
abbr gp "git push"
abbr gcm "git commit -m"

# Aliases (Traditional wrapper functions)
alias ls "eza --group-directories-first"
alias ll "eza -lah --git --group-directories-first"
alias la "eza -a --group-directories-first"
alias lt "eza --tree --level=2"
# eza's default colours map to wallpaper-generated ANSI slots (blue dirs come out brown);
# keep only bold dirs, accent-coloured executables and git changes, italic links; dim the rest
set -gx EZA_COLORS (string join : reset di=1 ex=1\;31 ln=3 or=3\;31 \
    ur=2 uw=2 ux=2 ue=2 gr=2 gw=2 gx=2 tr=2 tw=2 tx=2 su=2 sf=2 xa=2 oc=2 \
    sn=0 sb=2 uu=0 un=0 uR=1\;31 gu=0 gn=0 gR=0 lc=0 lm=0 da=2 xx=2 \
    ga=31 gm=31 gd=31 gv=31 gt=31 gi=2 gc=1\;31 Gm=0 Go=0 Gc=0 Gd=31)

function packettracer
    set -x QT_QPA_PLATFORM xcb
    /usr/sbin/packettracer &
    disown

    # give it time to actually open a window
    sleep 15

    # poll until the window is gone
    while niri msg windows | grep -q 'App ID: "PacketTracer"'
        sleep 2
    end

    # window closed — kill whatever's left
    pkill -9 -f PacketTracer
    pkill -9 -f QtWebEngineProcess
    pkill -9 -f packettracer
end

# ── dev tools ──
if status is-interactive
    type -q fzf;      and fzf --fish | source          # Ctrl+R history, Ctrl+T files, Alt+C cd
    type -q zoxide;   and zoxide init fish | source    # z <dir>
    type -q direnv;   and direnv hook fish | source    # per-project .envrc
    type -q mise;     and mise activate fish | source  # per-project tool versions
    type -q atuin;    and atuin init fish --disable-up-arrow | source
    type -q starship; and starship init fish | source

    abbr lg lazygit
    abbr gd "git diff"
    abbr gl "git log --oneline --graph -20"
end

alias ghidra ghidra-wayland


# Added by Antigravity CLI installer
set -gx PATH "/home/usr/.local/bin" $PATH

# sudo -A: floating kitty password prompt (niri rule app-id="askpass")
set -gx SUDO_ASKPASS ~/.local/bin/askpass-kitty
