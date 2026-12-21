{
  inputs,
  ...
}:

{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    # 直接读取同目录下的 umbriel-config.toml 作为原始字符串
    settings = builtins.readFile ./umbriel-config.toml;
  };
}
