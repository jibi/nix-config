{ ... }:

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
      pbcopy = "xclip -selection clipboard";
      systemctl = "sudo systemctl";
    };
    sessionVariables = {
      EDITOR = "nvim";
    };
    initContent = ''
      setopt NO_HUP
      function gs() {
        git commit -a --amend --no-edit
      }
    '';
  };
}
