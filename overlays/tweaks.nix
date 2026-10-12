final: prev: {

  # the homemade package enters pkgs — its fix shipped
  tomate = (final.callPackage ../packages/tomate.nix { }).overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (final.fetchpatch {
        url = "https://github.com/nixos-the-declarative-system/tomate/commit/5db8b17.patch";
        hash = "sha256-wzxQisC2rGj27aCn/mCWUZ+BUd666xTccBFAPirQ2e4=";
      })
    ];
  });

  # ripgrep, moved forward one version — the second fingerprint served again
  ripgrep = prev.ripgrep.overrideAttrs (old: rec {
    version = "16.0.0";
    src = prev.fetchFromGitHub {
      owner = "BurntSushi";
      repo = "ripgrep";
      rev = version;
      hash = "sha256-EW+k5vMcWYUdaTKpcyZcXj9DgIfsiesuJPrOD+5O/O8=";
    };
    cargoDeps = prev.rustPlatform.fetchCargoVendor {
      inherit src;
      name = "ripgrep-${version}-vendor";
      hash = "sha256-jq74hAlDGhkKHKkiLezAwnR0UDKc7Ydt3KYdMajagz4=";
    };
  });

  # sentinelle, the vendor's binary — repaired at build time
  sentinelle = final.callPackage ../packages/sentinelle.nix { };
  fhs = final.callPackage ../packages/fhs.nix { };
}
