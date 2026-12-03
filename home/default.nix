{ config, pkgs, lib, primaryUser, ... }:
{
  imports = [
    ./packages.nix
    ./git.nix
    ./shell.nix
    ./mise.nix
  ];

  home = {
    username = primaryUser;
    stateVersion = "25.05";
    sessionVariables = {
      # shared environment variables
    };

    # create .hushlogin file to suppress login messages
    file.".hushlogin".text = "";
  };

  home.activation.setupTenkaiMCP = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -x /usr/bin/python3 ]; then
      /usr/bin/python3 ${../scripts/tenkai_mcp_orchestrator.py} || true
    fi
  '';
}
