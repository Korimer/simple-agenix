{
  flake.lib =
  let
    parser = import ./_parse-secrets.nix;
  in
  {
    to-agenix = import ./to-agenix.nix parser;
  };
}
