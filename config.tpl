version: 2
ethernets:
  enp1s0:
    dhcp4: false
    addresses: [${ip}/24]
    routes:
      - to: default
        via: 10.10.10.1
    nameservers:
      addresses: [10.10.10.1]
