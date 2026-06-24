From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/system-path: don't link `/etc/xdg/` uncoditionally"
Date: Wed, 24 Jun 2026 01:15:40 +0000
Message-ID: <534752.c4784997227@nixpkgs.nixlore.dev>
In-Reply-To: <534752@nixpkgs.nixlore.dev>
References: <534752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534752#issuecomment-4784997227
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534752 --package nixosTests.pantheon --package systemd.nixosTests.systemd-user-tmpfiles-rules --package nixosTests.xfce`
Commit: `b12656477c958885ea7469f18efe45967fee22c1`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.pantheon
- nixosTests.xfce

  :white_check_mark: 1 package built:

- systemd.nixosTests.systemd-user-tmpfiles-rules
