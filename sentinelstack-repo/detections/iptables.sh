#!/bin/sh
# SYN flood limiting on the Docker FORWARD chain (report Figure 4.16). Lab use only.
iptables -I FORWARD 1 -p tcp --syn -m limit --limit 10/s --limit-burst 20 -j ACCEPT
iptables -I FORWARD 2 -p tcp --syn -j LOG --log-prefix "SYN_FLOOD: " --log-level 4
iptables -I FORWARD 3 -p tcp --syn -j DROP
