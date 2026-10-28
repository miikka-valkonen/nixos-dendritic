{
  flake.modules.homeManager.git = {user, ...}: {
    programs.git = {
      enable = true;

      settings = {
        user = {
          name =
            let maybeName = user.name or null;
            in if maybeName != null then maybeName else user.username;
          inherit (user) email;
        };
        alias = {
          ec = "config --global -e";
          st = "status";
          co = "checkout";
          cob = "checkout -b";
          com = "checkout master";
          cobf = "!f() { git up; git checkout -b feature/$1 ; }; f";
          up = "!git pull --rebase --prune $@";
          done = "!\"git com; git up; git bc\"";
          uncommit = "reset --soft HEAD~1";
        };
        core = {
          editor = "nvim";
          commentchar = ";";
          hooksPath = "~/git-hooks";
          pager = "delta";
        };
        interactive.diffFilter = "delta --color-only";
        delta.navigate = "true";
        merge.conflictStyle = "zdiff3";
        push.autoSetupRemote = "true";
      };
    };
  };
}
