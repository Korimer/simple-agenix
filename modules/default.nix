{
  perSystem = {self, ...}: {
    nixosModules.default = self.nixosModules.agenix-wrapper;
    nixosModules.agenix-wrapper = {

    };
  };
}
