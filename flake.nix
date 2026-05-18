# nix develop
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    blueprint.url = "github:theepicviolin/blueprint";
    blueprint.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: inputs.blueprint { inherit inputs; };
}
