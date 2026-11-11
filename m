From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] lxc: fix CVE-2026-100395
Date: Wed, 11 Nov 2026 17:20:37 +0000
Message-ID: <586778.c6802508864@nixpkgs.nixlore.dev>
In-Reply-To: <586778@nixpkgs.nixlore.dev>
References: <586778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586778#issuecomment-6802508864
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586778 --tests`
Commit: `11c82e5814cc52027ad9b104ce7237b111eac77d`

---
### `x86_64-linux`

  ✅ 4 tests built:

- lxc.tests.incus-lts
- incus.tests
- incus-lts.tests
- lxc.tests.lxc

  ✅ 11 packages built:

- haskellPackages.bindings-lxc
- haskellPackages.lxc
- incus-lts
- incus
- lxc
- pipework
- rubyPackages.ruby-lxc (rubyPackages_3_4.ruby-lxc)
- rubyPackages_3_3.ruby-lxc
- rubyPackages_4_0.ruby-lxc
- waydroid
- waydroid-nftables
