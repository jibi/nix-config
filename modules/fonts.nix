{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      dejavu_fonts          # DejaVu Sans / Serif / Mono
      liberation_ttf        # Liberation family (metric-compatible with Arial, etc.)
      noto-fonts            # Unicode coverage
      noto-fonts-cjk-sans   # Chinese, Japanese, Korean
      noto-fonts-color-emoji # Emoji support
      fira-code             # Great monospace programming font
      font-awesome          # Icons for some applications

      corefonts  # Microsoft TrueType Core Fonts
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "DejaVu Serif" ];
        sansSerif = [ "DejaVu Sans" ];
        monospace = [ "DejaVu Sans Mono" ];
      };
    };
  };
}
