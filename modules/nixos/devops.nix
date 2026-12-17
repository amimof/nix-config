{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
		kubectl
		kubectx
		kubecolor
		kustomize
		fluxcd
		clusterctl
		talosctl
		openstackclient
  ];
}
