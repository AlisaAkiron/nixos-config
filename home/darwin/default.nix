{ pkgs, ... }:

{
  imports = [
    ./apple-defauilts.nix
    ./zsh-profile.nix
  ];

  # Clash Party: set dns.nameserver-policy["+.alisaqaq.moe"] to 127.0.0.1:15353
  # and exclude the suffix from fake IPs. Mihomo binds upstream DNS to the
  # physical interface. Let macOS route these queries over LAN or Tailscale.
  launchd.agents.home-dns = {
    enable = true;
    config = {
      ProgramArguments = [
        "${pkgs.dnsmasq}/bin/dnsmasq"
        "--keep-in-foreground"
        "--conf-file="
        "--pid-file="
        "--bind-interfaces"
        "--listen-address=127.0.0.1"
        "--port=15353"
        "--no-hosts"
        "--no-resolv"
        "--cache-size=0"
        "--server=/alisaqaq.moe/10.233.100.10"
      ];
      RunAtLoad = true;
      KeepAlive = true;
    };
  };
}
