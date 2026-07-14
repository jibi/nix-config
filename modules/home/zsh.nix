{ homeBin, ... }:

{
  programs.zsh = {
    enable = true;

    oh-my-zsh = {
      enable = true;

      theme = "robbyrussell";
      plugins = [ "git" ];
    };

    shellAliases = {
      vim = "nvim";
      deploy-rpi = "nixos-rebuild switch --flake .#rpi --target-host rpi --sudo";
      int = "wlr-randr --output DP-2 --off --output eDP-1 --on";
      ext = "wlr-randr --output eDP-1 --off --output DP-2 --on";
    };

    sessionVariables = {
      EDITOR = "nvim";
    };

    envExtra = ''
      export PATH="$HOME/${homeBin}:$PATH"
    '';

    initContent = ''
      setopt NO_HUP
      function claude() {
        command claude "$@"; printf '\e[>0u'
      }
      function gs() {
        git commit -a --amend --no-edit
      }
    '';
  };
}
