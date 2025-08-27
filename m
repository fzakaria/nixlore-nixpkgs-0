From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.30.0 -> 2.0.3; nixos/synthing: fix flags against 2.0
Date: Wed, 27 Aug 2025 13:13:16 +0000
Message-ID: <436432.r3159742581@nixpkgs.nixlore.dev>
In-Reply-To: <436432@nixpkgs.nixlore.dev>
References: <436432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436432#pullrequestreview-3159742581
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only thing left IMO is to add an entry in the release notes, since this is a major release. Thanks!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436432`
Commit: `b8a57921d4d1f7cfa48adf8a0f87bfe6d2b2fd09`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- qsyncthingtray

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray
- syncthingtray-minimal

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray
- syncthingtray-minimal

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
