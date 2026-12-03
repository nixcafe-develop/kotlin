{ inputs, system, ... }:
inputs.git-hooks.lib.${system}.run {
  src = ../../..;

  hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;

    # Add `pkgs` to the module header (`{ inputs, pkgs, system, ... }:`) when enabling ktlint.
    # ktlint = {
    #   enable = true;
    #   name = "ktlint";
    #   entry = "${pkgs.ktlint}/bin/ktlint --format";
    #   files = "\\.kts?$";
    # };
  };
}
