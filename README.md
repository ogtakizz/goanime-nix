# GoAnime Nix Flake

A standalone Nix flake for [GoAnime](https://github.com/alvarorichard/GoAnime), a terminal application for searching, streaming and downloading anime, movies and TV shows in English and Brazilian Portuguese.

## Notes

- This flake packages the official prebuilt Linux binary (x86_64 only) inside an FHS environment, so it runs unmodified on NixOS.
- Don't use `goanime --update`: the Nix store is read-only. Update with `nix flake update goanime-nix`.
- A GitHub Action checks for new upstream releases daily and updates the version and hash automatically.

## Usage
For how to use GoAnime itself, check the [upstream documentation](https://github.com/alvarorichard/GoAnime#usage).

### Run directly
You can run GoAnime directly without installing it:
```bash
nix run github:ogtakizz/goanime-nix
```

### Install in NixOS or Home Manager
Add this flake to your inputs:
```nix
inputs.goanime-nix = {
    url = "github:ogtakizz/goanime-nix";
    inputs.nixpkgs.follows = "nixpkgs";
};
```

And make sure the package is available to your system:
```nix
outputs = {self, nixpkgs, goanime-nix, ...}@inputs:
    let
        system = "x86_64-linux";
        specialArgs = { inherit system inputs; };
    in
        # myhost is just an example, use your own hostname
        nixosConfigurations.myhost = nixpkgs.lib.nixosSystem = {
          inherit specialArgs;
          modules = [ ./configuration.nix ];
        };
```

Then, in your configuration.nix add it to your packages:
```nix
{ inputs, pkgs, ... }:
{
    environment.systemPackages = [
        inputs.goanime-nix.packages.${system}.default
    ];
}
```
If you use Home Manager as a NixOS module, also set home-manager.extraSpecialArgs = specialArgs; and use home.packages instead of environment.systemPackages.1

## Contributing
If you find something broken or not working as expected, feel free to open an issue or submit a pull request.

## License
This flake is licensed under the [MIT License](./LICENSE). GoAnime itself is also licensed under the [MIT License](https://github.com/alvarorichard/GoAnime/blob/main/LICENSE).
