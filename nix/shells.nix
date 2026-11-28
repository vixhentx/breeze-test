{ ... }:
{
  perSystem =
    { inputs', ... }:
    let
      inherit (inputs') breeze;
    in
    {
      devShells.default = breeze.devShells.arm;
      devShells.native = breeze.devShells.native;
    };
}
