{ ... }:
{
  perSystem =
    { inputs', pkgs, ... }:
    let
      inherit (inputs') breeze;
    in
    {
      devShells.default = breeze.devShells.arm.overrideAttrs (old: {
        nativeBuildInputs = [
          pkgs.gcc-arm-embedded
        ]
        ++ (old.nativeBuildInputs or [ ]);
      });
      devShells.native = breeze.devShells.native;
    };
}
