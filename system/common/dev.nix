{
  username,
  pkgs,
  ...
}:
{
  programs.devenv.enable = true;

  users.users.${username}.packages = with pkgs; [
    github-copilot-cli
    github-copilot-app
    devcontainer
    gh
    nodejs_latest
    prettierd
    prettier
    cargo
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
    vscode.fhs
  ];
}
