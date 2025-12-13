From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/automatic-timezoned: Fix boot delays and systemd unit ordering
Date: Sat, 13 Dec 2025 06:22:33 +0000
Message-ID: <470359.c3649035103@nixpkgs.nixlore.dev>
In-Reply-To: <470359@nixpkgs.nixlore.dev>
References: <470359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470359#issuecomment-3649035103
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To save others the time (though I think it's quite obvious that the commit doesn't touch any packages):

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470359`
Commit: `718167630e3d15ac76f80b4f07f0a8febb2fb6eb`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual
