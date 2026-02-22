# @path: ~/projects/nixproj/derivations/unrpyc/sources.nix
# @author: redskaber
# @description: Verified source for unrpyc
# @reference: https://github.com/CensoredUsername/unrpyc

{ fetchFromGitHub }:
let
  unrpycSource = {
    version = "2.0.3";
    src = fetchFromGitHub {
      owner = "CensoredUsername";
      repo = "unrpyc";
      rev = "b6cfa8e9732e0565ae149fcab6ca851b60600c5a";
      hash = "sha256-0sjpjGiVbbr3vrLzJmh72u1r7szq34jCGqP7nsqitpY=";
    };
  };
in
{
  "x86_64-linux" = unrpycSource;
  "aarch64-linux" = unrpycSource;
  "x86_64-darwin" = unrpycSource;
  "aarch64-darwin" = unrpycSource;
}



