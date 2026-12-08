{ inputs, ... }:
{
  flake = {self, ...}: {
    nixosModules.default = self.nixosModules.agenix-wrapper;
    nixosModules.agenix-wrapper = {
      imports = [ inputs.agenix.nixosModules.age ];
    };
  };
}
