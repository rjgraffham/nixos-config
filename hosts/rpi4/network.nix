{ config, ... }:

{

  # set static IPv4 on ethernet (.3)
  networking.interfaces.end0.ipv4.addresses = [{
    address = "192.168.1.3";
    prefixLength = 24;
  }];

  # set default v4 gateway on ethernet
  networking.defaultGateway = {
    address = "192.168.1.254";
    interface = "end0";
  };

  # use cloudflare DNS, with fallback to google DNS
  networking.nameservers = [ "1.1.1.1" "1.0.0.1" "8.8.8.8" "8.8.4.4" ];

}
