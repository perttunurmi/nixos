{ pkgs, ... }: {
  imports = [
  ];

  environment.defaultPackages = with pkgs; [
    opencode
    jujutsu
    gh
    git
    nodejs_latest
    prettierd
    prettier
    cargo
    man-pages
    vim
    tldr
    gcc
    clang
    clang-uml
    clang-manpages
    clang-tools
    llvmPackages.openmp
    bear
    python3
    uv
    tree-sitter
    devenv
    vscode.fhs
  ];
}
