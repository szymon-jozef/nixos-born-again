{
  flake.nixosModules.fish = {
    programs.fish.enable = true;
  };

  flake.homeModules.fish = {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;

      settings = {
        add_newline = true;
      };
    };

    programs.devenv.enableFishIntegration = true;

    programs.fish = {
      enable = true;
      loginShellInit = # fish
        ''
          fish_add_path --move --prepend --path /run/wrappers/bin "$HOME/.nix-profile/bin" /nix/var/nix/profiles/default/bin /run/current-system/sw/bin
        '';

      interactiveShellInit = # fish
        ''
          # no dum greeting
          set fish_greeting ""

          set -gx GPG_TTY (tty)

          fish_vi_key_bindings

          direnv hook fish | source

          fastfetch-smol
        '';

      functions = {
        update_files = {
          body =
            # fish
            ''
              echo "=== System packages updates ==="
              pushd /etc/nixos

              git add -A
              git commit -m 'chore: state before pulling'

              if git pull
                  nh os switch
              end

              popd
            '';

        };

        update = {
          body =
            # fish
            ''
              echo "=== System packages update ==="
              pushd /etc/nixos

              if git pull
                git add -A
                git commit --allow-empty -m "chore: state before system update"
                
                nh os switch -u
                
                if test $status -eq 0
                    git add ./flake.lock
                    git commit --allow-empty -m "chore: update system flake.lock"
                    git push
                else
                    echo "Error while updating system flake!"
                end
              else
                echo "Error: 'git pull' failed in /etc/nixos. Skipping system update."
              end

              popd
            '';
        };

        update_noswitch.body =
          # fish
          ''
            echo "=== System packages update ==="
            pushd /etc/nixos

            if git pull
            git add -A
            git commit --allow-empty -m "chore: state before system update"

            nh os boot -u

                if test $status -eq 0
                    git add ./flake.lock
                    git commit --allow-empty -m "chore: update system flake.lock (not yet tested)"
                    git push
                else
                    echo "Error while updating system flake!"
                end

            else
                echo "Error: `git pull` failed! System wasn't updated"
            end

            popd
          '';

        y.body =
          # fish
          ''
            set tmp (mktemp -t "yazi-cwd.XXXXXX")
            command yazi $argv --cwd-file="$tmp"
            if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
            	builtin cd -- "$cwd"
            end
            command rm -f -- "$tmp"
          '';
      };

      shellAliases = {
        ls = "eza";
        lst = "eza --tree"; # ls is a bin name for eza, or at least it should be. This config is undergoing some changes, so it may be broken...
        rm = "trash";
      };
    };
  };
}
