# @path: ~/projects/nixproj/derivations/unrpyc/nix/package.nix
# @anthor: redskaber
# @datetime: 2026-02-22
# @description: nix derivation build for unrpyc

{ pkgs ? import <nixpkgs> {} }:
let
  inherit (pkgs) lib stdenv fetchFromGitHub;
  sources = import ./sources.nix { inherit fetchFromGitHub; };
  source =
    sources.${stdenv.hostPlatform.system}
    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
  pname = "unrpyc";
  inherit (source) version src;
  meta = {
    homepage = "https://github.com/CensoredUsername/unrpyc";
    description = "A ren'py script decompiler";
    platforms = [ "x86_64-linux" ];
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ redskaber ];
  };
  installPhase = ''
    mkdir -p $out/core
    mkdir -p $out/bin

    # 复制核心文件
    cp    unrpyc.py       $out/core
    cp    deobfuscate.py  $out/core
    cp -r decompiler      $out/core
    cp -r un.rpyc         $out/core

    # 创建可执行包装脚本
    cat > $out/bin/unrpyc << EOF
    #!/bin/sh
    exec ${pkgs.python312}/bin/python $out/core/unrpyc.py "\$@"
    EOF

    cat > $out/bin/deobfuscate << EOF
    #!/bin/sh
    exec ${pkgs.python312}/bin/python $out/core/deobfuscate.py "\$@"
    EOF

    # 设置执行权限
    chmod +x $out/bin/unrpyc
    chmod +x $out/bin/deobfuscate
    chmod +x $out/core/unrpyc.py
    chmod +x $out/core/deobfuscate.py

    # 安装许可证和文档
    mkdir -p $out/share/doc/unrpyc
    cp LICENSE README.md $out/share/doc/unrpyc/
  '';
in stdenv.mkDerivation (finalAttrs: {
  inherit
    pname
    version
    src
    meta
    installPhase
  ;
})



