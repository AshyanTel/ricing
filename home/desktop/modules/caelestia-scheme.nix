{ ... }:
let
  mocha = {
    rosewater = "f5e0dc"; flamingo = "f2cdcd"; pink = "f5c2e7";
    mauve = "cba6f7"; red = "f38ba8"; maroon = "eba0ac";
    peach = "fab387"; yellow = "f9e2af"; green = "a6e3a1";
    teal = "94e2d5"; sky = "89dceb"; sapphire = "74c7ec";
    blue = "89b4fa"; lavender = "b4befe";
    text = "cdd6f4"; subtext1 = "bac2de"; subtext0 = "a6adc8";
    overlay2 = "9399b2"; overlay1 = "7f849c"; overlay0 = "6c7086";
    surface2 = "585b70"; surface1 = "45475a"; surface0 = "313244";
    base = "1e1e2e"; mantle = "181825"; crust = "11111b";

    term0 = "45475a"; term1 = "f38ba8"; term2 = "a6e3a1"; term3 = "f9e2af";
    term4 = "89b4fa"; term5 = "f5c2e7"; term6 = "94e2d5"; term7 = "bac2de";
    term8 = "585b70"; term9 = "f38ba8"; term10 = "a6e3a1"; term11 = "f9e2af";
    term12 = "89b4fa"; term13 = "f5c2e7"; term14 = "94e2d5"; term15 = "a6adc8";

    primary_paletteKeyColor = "cba6f7";
    secondary_paletteKeyColor = "b4befe";
    tertiary_paletteKeyColor = "f5c2e7";
    neutral_paletteKeyColor = "6c7086";
    neutral_variant_paletteKeyColor = "7f849c";

    background = "1e1e2e"; onBackground = "cdd6f4";
    surface = "11111b"; surfaceDim = "181825"; surfaceBright = "45475a";
    surfaceContainerLowest = "11111b"; surfaceContainerLow = "181825";
    surfaceContainer = "313244"; surfaceContainerHigh = "45475a";
    surfaceContainerHighest = "585b70";
    onSurface = "cdd6f4"; surfaceVariant = "45475a";
    onSurfaceVariant = "bac2de";
    inverseSurface = "cdd6f4"; inverseOnSurface = "1e1e2e";
    outline = "6c7086"; outlineVariant = "45475a";
    shadow = "000000"; scrim = "000000"; surfaceTint = "cba6f7";

    primary = "cba6f7"; onPrimary = "1e1e2e";
    primaryContainer = "494054"; onPrimaryContainer = "e6d9fb";
    inversePrimary = "8839ef";
    secondary = "b4befe"; onSecondary = "1e1e2e";
    secondaryContainer = "434656"; onSecondaryContainer = "b4befe";
    tertiary = "f5c2e7"; onTertiary = "1e1e2e";
    tertiaryContainer = "544750"; onTertiaryContainer = "f5c2e7";
    error = "f38ba8"; onError = "1e1e2e";
    errorContainer = "533940"; onErrorContainer = "f2cdcd";

    primaryFixed = "cba6f7"; primaryFixedDim = "b490e8";
    onPrimaryFixed = "1e1e2e"; onPrimaryFixedVariant = "45475a";
    secondaryFixed = "b4befe"; secondaryFixedDim = "9ca7e8";
    onSecondaryFixed = "1e1e2e"; onSecondaryFixedVariant = "45475a";
    tertiaryFixed = "f5c2e7"; tertiaryFixedDim = "dca9cf";
    onTertiaryFixed = "1e1e2e"; onTertiaryFixedVariant = "45475a";

    klink = "89b4fa"; klinkSelection = "89b4fa";
    kvisited = "cba6f7"; kvisitedSelection = "cba6f7";
    knegative = "f38ba8"; knegativeSelection = "f38ba8";
    kneutral = "fab387"; kneutralSelection = "fab387";
    kpositive = "a6e3a1"; kpositiveSelection = "a6e3a1";

    success = "a6e3a1"; onSuccess = "1e1e2e";
    successContainer = "404f3f"; onSuccessContainer = "a6e3a1";
  };
in
{
  xdg.stateFile."caelestia/scheme.json".text = builtins.toJSON {
    name = "catppuccin";
    flavour = "mocha";
    mode = "dark";
    variant = "vibrant";
    colours = mocha;
  };
}
