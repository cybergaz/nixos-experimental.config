# System packages common to every machine.
# Machine-specific extras live in ./hosts/<name>/default.nix.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    git
    wget
    jq
    fd
    killall
    tmux

    tree-sitter

    openssl
    websocat
    whois
    dig
    pv
    pstree
    tmate

    alacritty
    waybar
    swayidle
    libnotify
    libgcc
    mako
    ly
    firefox-bin
    google-chrome
    wofi
    btop
    lazygit
    # rustup            # rust comes from rust-overlay in ./dev.nix
    zig
    bun
    nodejs
    python315
    fzf
    unrar
    zip
    unzip
    ripunzip
    ripgrep
    bat
    eza
    xcp
    gcc
    gnumake
    wl-clipboard
    cliphist
    iwgtk
    nemo
    brightnessctl
    hyprlock
    hyprpicker
    xwayland-satellite
    grim
    slurp
    cloudflare-warp
    zoxide
    mpv
    fastfetch
    onefetch
    swww
    viewnior
    dust
    gnome.gvfs
    aria2
    usbutils
    pkg-config
    mold
    clang
    # fast-cli
    playerctl
    ffmpeg
    ncdu
    nvtopPackages.intel
    # caligula # for usb flashing

    awscli2
    postgresql
    go
    code-cursor
    nil
    nixfmt

    telegram-desktop
    discord
    postman
    obsidian
    pavucontrol
    spotify

    wiremix
    impala
    bluetui
  ];
}
