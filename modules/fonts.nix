{
  lib,
  pkgs,
  ...
}:
{
  fonts.enableDefaultPackages = false;

  fonts.packages =
    with pkgs;
    lib.mkForce [
      inter
      liberation_ttf
      jetbrains-mono
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
    ];

  fonts.fontconfig = {
    enable = true;
    allowBitmaps = false;

    defaultFonts = {
      sansSerif = [
        "Inter"
        "Noto Sans"
        "Noto Sans CJK SC"
        "Noto Sans CJK TC"
        "Noto Sans CJK JP"
        "Noto Sans CJK KR"
        "DejaVu Sans"
        "Noto Color Emoji"
      ];

      serif = [
        "Noto Serif"
        "Noto Serif CJK SC"
        "Noto Serif CJK TC"
        "Noto Serif CJK JP"
        "Noto Serif CJK KR"
        "DejaVu Serif"
        "Noto Color Emoji"
      ];

      monospace = [
        "JetBrains Mono"
        "Noto Sans Mono"
        "Noto Sans Mono CJK SC"
        "Noto Sans Mono CJK TC"
        "Noto Sans Mono CJK JP"
        "Noto Sans Mono CJK KR"
        "DejaVu Sans Mono"
        "Noto Color Emoji"
      ];

      emoji = [
        "Noto Color Emoji"
      ];
    };
  };

  # better font rendering by enabling stem darkening
  # https://blog.aktsbot.in/no-more-blurry-fonts.html
  # https://freetype.org/freetype2/docs/reference/ft2-properties.html#no-stem-darkening
  # environment.sessionVariables.FREETYPE_PROPERTIES = "cff:no-stem-darkening=0 autofitter:no-stem-darkening=0";
}
