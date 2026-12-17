{ pkgs, ... }:
let
  agentTools = with pkgs; [
    git
    gnumake
    go
    gopls
    nodejs
    ripgrep
    fd
    curl
    cacert
    vim
    lsof
    net-tools
    claude-code
    opencode
    zsh
    fish
    zig
    unzip
    vhs
		gcc
		openssl
		jq
		kubeseal
		cue
		timoni
  ];
in
{

  environment.systemPackages = with pkgs; [
		opencode
	];

	dotfiles.links.".config/opencode" = "/opencode/dot-config/opencode";

	# Isolated agent container runs OpenCode.
	# We also need claude code because the opencode-with-claude plugin requires it.
  containers.opencode = {
    autoStart = false;
    privateNetwork = true;
    hostAddress = "192.168.100.1";
    localAddress = "192.168.100.2";

    bindMounts = {
      "/workspace" = {
        hostPath = "/home/amir/Projects/";
        isReadOnly = false;
      };
    };

    config = { config, pkgs, lib, ... }: {
      system.stateVersion = "26.05";
      networking.useHostResolvConf = lib.mkForce false;
      services.resolved.enable = true;
			programs.nix-ld.enable = true;
      users.users.agent = {
        isNormalUser = true;
        home = "/home/agent";
        extraGroups = [ ];
      };

			networking.firewall.allowedTCPPorts = [ 3456 4096 ];

			nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
				"claude-code"
			];

			nix.settings.experimental-features = [
				"nix-command"
				"flakes"
			];

			environment.systemPackages = agentTools;

			systemd.services.opencode-server = {
				description = "OpenCode API Server";

				wantedBy = [ "multi-user.target" ];
				after = [ "network.target" ];

				path = agentTools;


				serviceConfig = {
					Type = "simple";
					ExecStart = "${pkgs.opencode}/bin/opencode serve --hostname 0.0.0.0 --port 4096";
					Restart = "on-failure";
					Environment = "CLAUDE_PROXY_HOST=0.0.0.0";
					RestartSec = "5s";
					User = "agent";
					WorkingDirectory = "/workspace";
					# Don't let a stuck OpenCode shutdown delay container shutdown.
					TimeoutStopSec = "15s";
					# Terminate the entire service cgroup, including child processes.
					KillMode = "control-group";
				};

			};

    };
  };


}
