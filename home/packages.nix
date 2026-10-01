{ config, lib, pkgs, ... }:

{
  home.sessionPath = [

  ];

  home.packages = with pkgs; [
    devenv
    # nufmt # Nushell formatter

    tree

    clang

    delta # diff stuff, https://github.com/dandavison/delta
    difftastic # A structural diff that understands syntax.
    # diff-so-fancy # better diff

    aria2 # multiprotocol downloader: HTTP/HTTPS/FTP/SFTP/BitTorrent/Metalink
    curl
    wget
    # curlie
    # httpie # HTTP requests tool, Python
    # xh # Friendly and fast tool for sending HTTP requests, written in Rust

    docker
    docker-credential-helpers
    lazydocker
    dive # docker images exploration, https://github.com/wagoodman/dive
    colima

    duf # better df
    gdu # better du
    fd # better find

    moreutils
    # procs # better ps
    ripgrep # better grep
    ack # find in files, grep-ish, https://linux.die.net/man/1/ack

    watch

    jqp # jq playground, https://github.com/noahgorstein/jqp
    fx # Terminal JSON viewer & processor, https://fx.wtf/
    duckdb # https://duckdb.org/ SQL to CSV, TSV and many APIs

    scc # better cloc - code stats

    hyperfine # benchmark command

    mediainfo
    libmediainfo

    yt-dlp

    bun # JavaScript runtime & package manager
    # corepack comes bundled with nodejs_22 below - adding the standalone
    # package too makes buildEnv conflict on bin/corepack

    awscli2
    kubectl

    gh # GitHub CLI
    postgresql #postgres for the psql

    # neovim + LazyVim runtime deps.
    # The config itself lives in ~/.config/nvim as a plain git clone of the
    # LazyVim starter - LazyVim owns lazy-lock.json, so nix stays out of it.
    neovim
    nodejs_22 # required by several LSP servers LazyVim installs
    unzip # mason.nvim unpacks its downloads with this
    tree-sitter
    lua-language-server
    stylua # lua formatter LazyVim's lang.lua extra expects

    herdr # from the herdr flake input, see overlays/herdr.nix
  ];
}
