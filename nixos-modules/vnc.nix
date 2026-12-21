{ pkgs, lib, ... }: 

{
  services.cockpit = {
    enable = true;
    port = 6550; # Ensure your Cloudflare Tunnel Service URL points to localhost:6550
    settings = {
      WebService = {
        AllowUnencrypted = true; 
        ProtocolHeader = "X-Forwarded-Proto";

        # CRITICAL FIX: Space-separated list containing HTTPS, HTTP, and WebSocket variants
        Origins = lib.mkForce "https://ssh.ftc25671.com http://ssh.ftc25671.com wss://ssh.ftc25671.com";
      };
    };
  };

  systemd.services.cockpit = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];
  };
}
