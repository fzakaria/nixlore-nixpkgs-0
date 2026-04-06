From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openvpn: 2.6.14 -> 2.6.19
Date: Mon, 06 Apr 2026 19:23:45 +0000
Message-ID: <506535.r4064047923@nixpkgs.nixlore.dev>
In-Reply-To: <506535@nixpkgs.nixlore.dev>
References: <506535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506535#pullrequestreview-4064047923
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506535 --additional-package openvpn.tests`
Commit: `d60c7cb9857dd4fdb4556b94bb268c61aba0c896`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mullvad

  :white_check_mark: 29 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- crowbar
- crowbar.dist
- eddie
- htb-toolkit
- ivpn-service
- ivpn-ui
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-nm
- kdePackages.plasma-nm.debug
- kdePackages.plasma-nm.dev
- kdePackages.plasma-nm.devtools
- namespaced-openvpn
- networkmanager-openvpn
- openvpn
- openvpn-auth-ldap
- openvpn.tests.initrd-network-openvpn
- openvpn.tests.systemd-initrd-networkd-openvpn
- pritunl-client
- riseup-vpn

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
