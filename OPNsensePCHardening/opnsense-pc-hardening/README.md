# OPNsense Firewall for PC Hardening

A home lab project where I put a dedicated hardware firewall in front of my PC and used it to block ads, trackers and malware domains at the DNS level.

## Summary

- Hardware: Protectli Vault mini PC with 4 Intel network ports
- Firewall OS: OPNsense 26.7 (amd64), installed from USB with ZFS
- Goal: protect one PC behind its own firewall and keep a log of the build
- Result: blocked 10 of 10 tested ad and tracker domains (0 of 10 before)

## Network layout

```
Internet
   |
ISP modem/router (192.168.1.0/24)
   |
WAN  igb1  (DHCP from ISP router)
OPNsense on Protectli Vault
LAN  igb0  192.168.10.1/24  (DHCP .100 to .200)
   |
My PC
```

## Hardware

The Protectli Vault has four ports labeled WAN, LAN, OPT1 and OPT2. WAN goes to the ISP router and LAN goes to my PC.

![Protectli Vault ports](images/01-protectli-vault-ports.jpg)

## Step 1: Install OPNsense

1. Downloaded the OPNsense amd64 installer image.
2. Wrote it to a USB drive with Rufus.
3. Booted the Protectli from the USB drive.
4. Chose Install (ZFS) from the installer menu.

![OPNsense installer menu](images/02-opnsense-installer-menu.jpg)

## Step 2: Fix the subnet overlap

### Problem

After install the firewall had no internet. Pings failed with "No route to host".

The console showed why. The ISP router uses 192.168.1.0/24 and OPNsense also uses 192.168.1.0/24 for its LAN by default:

- LAN (igb0): 192.168.1.1/24
- WAN (igb1): 192.168.1.252/24 from the ISP router

The same subnet was on both interfaces. The default gateway (192.168.1.1) was the same as the firewall's own LAN address, so internet traffic was routed back into the LAN instead of out the WAN.

![Console showing the subnet overlap](images/03-console-subnet-overlap.jpg)

### Fix

From the console menu, option 2 (Set interface IP address), I moved the LAN to its own subnet:

- LAN address: 192.168.10.1
- Subnet: /24
- DHCP server: on, range 192.168.10.100 to 192.168.10.200

Then I rebooted the firewall to clear the old routes. Internet worked after the reboot.

![Console changing the LAN address](images/04-console-lan-ip-change.jpg)

### CCNA note

Cisco IOS will not let you put overlapping subnets on two interfaces. It gives an "overlaps with" error. OPNsense allows it and fails without a clear error, so you have to catch it yourself. The fix is to always use a LAN subnet that is different from the network upstream.

## Step 3: DNS blocklists

I turned on blocklists in Unbound DNS (Services > Unbound DNS > Blocklist) and applied them to my LAN, 192.168.10.0/24.

Lists used:

- Steven Black (ads and malware)
- Hagezi Pro (ads, trackers, telemetry)
- URLhaus (malware sites)

When a domain is on a list, Unbound answers with 0.0.0.0, so the PC never connects to it.

## Step 4: Force all DNS through the firewall

Blocklists only work if the PC actually asks the firewall. Apps and browsers can use their own DNS servers to get around it. To stop that I added LAN rules in this order:

| Order | Action | Source | Destination | Port | Why |
|---|---|---|---|---|---|
| 1 | Pass | LAN net | LAN address | 53 | Allow DNS to the firewall |
| 2 | Block | LAN net | any | 53 | Block DNS to any other server |

I also turned off Secure DNS (DNS over HTTPS) in the browser, because it sends DNS over port 443 and skips the firewall. uBlock Origin in the browser is a good second layer on top of this.

## Testing and results

### Test 1: nslookup

I looked up doubleclick.net through the firewall (192.168.10.1).

Before the blocklists, it returned real Google addresses:

![nslookup before blocklist](images/05-nslookup-before-blocklist.png)

After the blocklists, it returned 0.0.0.0, which means blocked:

![nslookup after blocklist](images/06-nslookup-after-blocklist.png)

### Test 2: 10 domain script

I wrote a short PowerShell script that looks up 10 known ad and tracker domains and counts how many are blocked. The script is in [scripts/dns-block-test.ps1](scripts/dns-block-test.ps1).

Domains tested: doubleclick.net, googleadservices.com, adservice.google.com, ads.yahoo.com, pagead2.googlesyndication.com, analytics.tiktok.com, hotjar.com, scorecardresearch.com, taboola.com, outbrain.com

I flushed the DNS cache with ipconfig /flushdns before each run.

Before: 0 of 10 blocked (0%)

![Script before, 0 percent](images/07-dns-test-before-0-percent.png)

After: 10 of 10 blocked (100%)

![Script after, 100 percent](images/08-dns-test-after-100-percent.png)

### Results table

| Test | Before | After |
|---|---|---|
| nslookup doubleclick.net | Real Google IPs | 0.0.0.0 |
| 10 domain script | 0 of 10 (0%) | 10 of 10 (100%) |

## Lessons learned

1. Keep the LAN subnet different from the ISP router's subnet. Overlap breaks routing and OPNsense does not warn you.
2. Reboot after changing interface addresses so old routes are cleared.
3. Do not trust browser based ad block test sites for this. An online ad block tester gave me a score of 74 with the blocklists on and also 74 with them off. The browser was changing the result, so the site was not measuring the firewall. Testing DNS directly with nslookup and a script gave clear before and after numbers.
4. DNS blocking only works if DNS cannot go around the firewall. Block outside DNS and turn off browser Secure DNS.

## Resume bullets

- Deployed an OPNsense 26.7 firewall on Protectli hardware to segment and protect a Windows workstation from the ISP network.
- Diagnosed a "No route to host" outage caused by overlapping 192.168.1.0/24 subnets on WAN and LAN, and fixed it by re-addressing the LAN to 192.168.10.0/24.
- Set up Unbound DNS blocklists (Steven Black, Hagezi Pro, URLhaus), raising blocked ad and tracker domains from 0% to 100% in a 10 domain test.
- Wrote firewall rules that force all LAN DNS through the firewall and block outside DNS servers, so the blocklists cannot be bypassed.
- Wrote a PowerShell script to measure DNS blocking before and after, replacing an unreliable browser test with repeatable results.

## Future work

- Lab VLANs on the LAN port (802.1Q trunk) with Hyper-V VMs, a Kali attacker VM and a Splunk SIEM.

## Folder layout

```
opnsense-pc-hardening/
  README.md
  images/
    01-protectli-vault-ports.jpg
    02-opnsense-installer-menu.jpg
    03-console-subnet-overlap.jpg
    04-console-lan-ip-change.jpg
    05-nslookup-before-blocklist.png
    06-nslookup-after-blocklist.png
    07-dns-test-before-0-percent.png
    08-dns-test-after-100-percent.png
  scripts/
    dns-block-test.ps1
```
