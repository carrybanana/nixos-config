{
  ...
}:

{
  nix.settings = {
    extra-substituters = [ "https://denial.cachix.org" ];
    extra-trusted-public-keys = [
      "denial.cachix.org-1:wd8YTnvPmugFrtdMJWtR1XdVknR3/g2nmBJkT+vAruo="
    ];
  };

  programs.denial = {
    enable = true;
    plugins.enable = true; # Optional Plugin Manager.
  };
}
