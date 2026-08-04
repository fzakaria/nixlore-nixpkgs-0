From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.(legacy|dc)_580: * -> 580.178.04
Date: Tue, 04 Aug 2026 18:02:29 +0000
Message-ID: <549211.c5182786406@nixpkgs.nixlore.dev>
In-Reply-To: <549211@nixpkgs.nixlore.dev>
References: <549211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549211#issuecomment-5182786406
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549211 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit --package linuxKernel.packages.linux_7_1.nvidia_dc.open --package linuxKernel.packages.linux_7_1.nvidia_dc.mod`
Commit: `385759205be2979fc1a97ed0ad65f2aa82ac4a71`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- linuxKernel.packages.linux_7_1.nvidia_dc.mod
- linuxKernel.packages.linux_7_1.nvidia_dc.open
