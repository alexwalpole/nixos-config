{ config, ... }:
let

  extraConfig = ''
    set -g base-index 1
    set -g mouse on
    # sort sessions by name by default
    bind s choose-tree -sZ -O name

    set-option -g status-position top
    set -g set-titles on
    set -g set-titles-string "#S:#I.#P #W"
    set -g status-style bg=default,fg=default
    set -g window-status-current-style fg=blue,bg=default,bold
    set -g status-left-length 50
    set -g status-left "[#S]"
    set -g status-left-style "bg=blue,fg=black"
    set -g status-right "[#(git -C #{pane_current_path} rev-parse --abbrev-ref HEAD)]"
    # set -g status-justify centre
    bind-key C-s set-option status



    set -g mode-style fg=brightyellow,bold,bg=default
    bind s choose-session -F "#[fg=green]» #{pane_current_path} #[fg=magenta](#(cd #{pane_current_path}; git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'no-git'))"

    set-option -g escape-time 10
  '';
in
{
  config = {
    programs.tmux = {
      tmuxp.enable = true;
      enable = true;
      shell = "${config.home.profileDirectory}/bin/fish";
      terminal = "tmux-256color";
      extraConfig = extraConfig;
    };

    xdg.configFile."/.tmuxp/nixos-config.yaml".text = ''
      session_name: dev
      start_directory: "~/nixos-config/"
      windows:
        - window_name: editor
          panes:
            - nvim
        - window_name: lazygit
          panes:
            - lazygit
        - window_name: terminal
          panes:
            - cowsay "hello"
    '';
  };

}
