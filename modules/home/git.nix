{
  pkgs,
  ...
}:
let
  gitUsername = "Pui Yong Qing";
  gitEmail = "puiyongqing@gmail.com";
in
{
  programs = {
    gh.enable = true;
    delta = {
      enable = true;
      enableGitIntegration = true;
      enableJujutsuIntegration = true;
      options = {
        line-numbers = true;
        navigate = true;
        hyperlinks = true;
      };
    };
    jujutsu = {
      enable = true;
      package = pkgs.jujutsu_git;
      settings = {
        user = {
          email = gitEmail;
          name = gitUsername;
        };
        ui = {
          editor = "hx";
          default-command = [ "log" ];
          diff-editor = ":builtin";
        };
      };
    };
    git = {
      enable = true;

      settings = {
        user = {
          name = gitUsername;
          email = gitEmail;
        };
        credential.helper = "libsecret"; # For store gmail app password
        # FOSS-friendly settings
        push.default = "simple"; # Match modern push behavior
        init.defaultBranch = "main"; # Set default new branches to 'main'
        log.decorate = "full"; # Show branch/tag info in git log
        log.date = "iso"; # ISO 8601 date format
        # Conflict resolution style for readable diffs
        merge.conflictStyle = "diff3";
        diff.colorMoved = "default";
        sendemail = {
          smtpserver = "smtp.gmail.com";
          smtpserverport = "587";
          smtpencryption = "tls";
          smtpuser = gitEmail;
        };
      };

      ignores = [
        ".direnv"
        ".venv"
        "target"
        "result"
        ".Trash-1000"
      ];
    };
  };
}
