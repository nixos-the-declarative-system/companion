{ config, pkgs, ... }:

{
  sops.secrets."runner/jury" = { };
  sops.secrets."runner/container" = { };

  users.groups.runner = { };

  sops.templates."runner-netrc" = {
    content = ''
      machine forge
      login forgejo
      password ${config.sops.placeholder."forge/token"}
    '';
    group = "runner";
    mode = "0440";
  };

  systemd.tmpfiles.rules = [
    "L+ /var/lib/forgejo-runner/jury/.netrc - - - - ${config.sops.templates."runner-netrc".path}"
  ];

  systemd.services.forgejo-runner-jury.serviceConfig.SupplementaryGroups = [ "runner" ];

  virtualisation.podman.enable = true;

  services.forgejo-runner.instances = {
    jury = {
      enable = true;
      settings.server.connections.forge = {
        url = "https://forge";
        # the UUID that YOUR forge gave this runner
        uuid = "13398069-c9dd-436c-b4fe-4ab33b9b1211";
      };
      secrets.server.connections.forge.token_url = config.sops.secrets."runner/jury".path;
      settings.runner.labels = [ "nixos:host" ];
      hostPackages = with pkgs; [
        bash coreutils curl gawk gitMinimal gnutar gzip
        nodejs wget nix
      ];
    };

    container = {
      enable = true;
      settings.server.connections.forge = {
        url = "https://forge";
        # the UUID that YOUR forge gave this runner
        uuid = "9b66187d-fa7e-4e58-9c0d-7f22694be37d";
      };
      secrets.server.connections.forge.token_url = config.sops.secrets."runner/container".path;
      settings.runner.labels = [ "ubuntu-latest:docker://ghcr.io/catthehacker/ubuntu:act-22.04" ];
      settings.container = {
        options = "--add-host=forge:192.168.122.97 -v /etc/ssl/certs/ca-certificates.crt:/etc/ssl/certs/ca-certificates.crt:ro";
        valid_volumes = [ "/etc/ssl/certs/ca-certificates.crt" ];
      };
    };
  };
}
