{ pkgs, ... }:

{
  services.ollama = {
    enable = true;

    # Experimental GPU acceleration through Vulkan
		package = pkgs.ollama-vulkan;
		environmentVariables = {
			OLLAMA_IGPU_ENABLE = "1";
			OLLAMA_VULKAN = "1";
		};
		host = "192.168.100.1";
		port  = 11434;

  };

	networking.firewall.allowedTCPPorts = [ 11434 ];
}
