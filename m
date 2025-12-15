From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linphone: fix sdk hash
Date: Mon, 15 Dec 2025 19:30:15 +0000
Message-ID: <471087.c3657254049@nixpkgs.nixlore.dev>
In-Reply-To: <471087@nixpkgs.nixlore.dev>
References: <471087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471087#issuecomment-3657254049
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471087 --checkout commit`
Commit: `fa308c6b96e945d2f456f53b911e4daf5211acc3`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- osmo-hnbgw

  :x: 22 packages failed to build:

- libosmoabis
- linphonePackages.bctoolbox
- linphonePackages.bcunit
- linphonePackages.belcard
- linphonePackages.belle-sip
- linphonePackages.belr
- linphonePackages.bzrtp
- linphonePackages.liblinphone
- linphonePackages.lime
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- linphonePackages.ortp
- msilbc
- osmo-bsc
- osmo-bts
- osmo-hlr
- osmo-hnodeb
- osmo-mgw
- osmo-msc
- osmo-sgsn
- trx

  :white_check_mark: 1 package built:

- nixpkgs-manual
