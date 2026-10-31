From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junos-eznc: 2.7.6 -> 2.8.3
Date: Sat, 31 Oct 2026 03:00:20 +0000
Message-ID: <523970.c6538127834@nixpkgs.nixlore.dev>
In-Reply-To: <523970@nixpkgs.nixlore.dev>
References: <523970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523970#issuecomment-6538127834
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 523970 --eval local`
Commit: [`75a685d7cc2b8086b77992c40cff625ca87e3ace`](https://github.com/NixOS/nixpkgs/commit/75a685d7cc2b8086b77992c40cff625ca87e3ace) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75a685d7cc2b8086b77992c40cff625ca87e3ace..pull/523970/head))
Merge: [`2e26c78dbd241aeabc7b0872bc190dbd7f8b9dbe`](https://github.com/NixOS/nixpkgs/commit/2e26c78dbd241aeabc7b0872bc190dbd7f8b9dbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41159575496/attempts/1

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- napalm
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-facts
- python313Packages.junos-eznc
- peering-manager
- python313Packages.napalm
- python313Packages.netutils
- python313Packages.napalm-ros
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.junos-eznc
- python313Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- napalm
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-facts
- python313Packages.junos-eznc
- peering-manager
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python314Packages.junos-eznc
- python313Packages.napalm-ros
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.napalm-hp-procurve
- python314Packages.napalm

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- napalm
- python313Packages.junos-eznc
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python314Packages.junos-eznc
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netutils
