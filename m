From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: install module via Kbuild
Date: Wed, 11 Nov 2026 09:30:27 +0000
Message-ID: <586225.c6792229378@nixpkgs.nixlore.dev>
In-Reply-To: <586225@nixpkgs.nixlore.dev>
References: <586225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586225#issuecomment-6792229378
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586225`
Commit: [`bdf3e5d37df1229697eb5d4fbbac72623190a18d`](https://github.com/NixOS/nixpkgs/commit/bdf3e5d37df1229697eb5d4fbbac72623190a18d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdf3e5d37df1229697eb5d4fbbac72623190a18d..pull/586225/head))
Merge: [`bba8f7a90ca08f91c2329382dc6c53056a43208f`](https://github.com/NixOS/nixpkgs/commit/bba8f7a90ca08f91c2329382dc6c53056a43208f)

Triggered by @nix-julia (149073815)
Logs: https://github.com/nix-julia/nixpkgs-review-gha/actions/runs/42974683340/attempts/2

---
### `x86_64-linux`
:x: 3 packages failed to build:

- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
:white_check_mark: 5 packages built:

- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_3.rtl8188eus-aircrack)
- linuxPackages_xanmod_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl8188eus-aircrack, linuxPackages_xanmod_stable.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)
