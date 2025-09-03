From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: add vsmodinstall-handler
Date: Wed, 03 Sep 2025 07:48:40 +0000
Message-ID: <439773.r3179387757@nixpkgs.nixlore.dev>
In-Reply-To: <439773@nixpkgs.nixlore.dev>
References: <439773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439773#pullrequestreview-3179387757
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! After installing temporarily with `nix profile install ./results/vintagestory-x86_64-linux` my browser doesn't pick it up yet (that is, without rebooting), but `xdg-open vintagestorymodinstall://` opens the game with an install dialog, so LGTM!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439773`
Commit: `9f28f25dac04c67114f5baa3da42b779ca3f433e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vintagestory

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
