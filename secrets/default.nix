{
  inputs,
  config,
  hostname,
  username,
  ...
}:
let
  userRO = {
    owner = username;
    group = "users";
    mode = "0400";
  };

  tokenNames = [ "github" ];

  dynamicSecrets =
    tokenNames
    |> map (n: {
      name = "token/${n}";
      value = userRO;
    })
    |> builtins.listToAttrs;
in
{
  imports = [ inputs.omniflake.flakes.sops-nix.nixosModules.sops ];

  sops = {
    defaultSopsFile = ./hosts/${hostname}.yaml;

    age.keyFile = "/var/lib/sops-nix/keys.txt";

    secrets = {
      "root_password".neededForUsers = true;
      "user_password".neededForUsers = true;
    }
    // dynamicSecrets;

    templates = {
      "access-tokens" = {
        owner = username;
        content = ''
          access-tokens = github.com=${config.sops.placeholder."token/github"}
        '';
      };
    };
  };
}
