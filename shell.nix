{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  packages = [
    pkgs.neovim
    pkgs.lua-language-server
    pkgs.rust-analyzer
    pkgs.clang-tools # provides clangd
    pkgs.ty
  ];
}
