From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix CVE-2026-100395
Date: Wed, 11 Nov 2026 13:19:19 +0000
Message-ID: <586672.c6796906591@nixpkgs.nixlore.dev>
In-Reply-To: <586672@nixpkgs.nixlore.dev>
References: <586672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586672#issuecomment-6796906591
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586672 --tests`
Commit: `12c174d8314382dc2abfae20f77405c949951540`

---
### `x86_64-linux`

  ✅ 4 tests built:

- incus.tests
- incus-lts.tests
- lxc.tests.lxc
- lxc.tests.incus-lts

  ✅ 10 packages built:

- haskellPackages.bindings-lxc
- haskellPackages.lxc
- incus-lts
- incus
- lxc
- pipework
- rubyPackages.ruby-lxc (rubyPackages_3_4.ruby-lxc)
- rubyPackages_4_0.ruby-lxc
- waydroid
- waydroid-nftables
