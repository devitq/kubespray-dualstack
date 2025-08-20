#cloud-config
network:
  version: 2
  ethernets:
    enp1s0:
      accept-ra: false
      dhcp4: false
      dhcp6: false
      addresses:
        - "${ipv4_address}/${ipv4_prefix}"
        - "${ipv6_address}/${ipv6_prefix}"
      gateway4: "${ipv4_gateway}"
      gateway6: "${ipv6_gateway}"
      nameservers:
        addresses:
          - "1.1.1.1"
          - "2606:4700:4700::1111"
