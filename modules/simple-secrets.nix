{ config, options, lib, ... }:
with lib.types;
{
  options.simple-secrets = mkOption {
    type = submodule { options = {
      agenix = mkOption {
        type = submodule { options = {
        identityPaths = mkOption {
          type = listOf str;

        };
      };};
    };};
  };
}
