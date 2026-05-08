From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 11:17:29 +0000
Message-ID: <518023.c4405985609@nixpkgs.nixlore.dev>
In-Reply-To: <518023@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#issuecomment-4405985609
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was not expecting rebuilds, but yes, of course

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518023`
Commit: `f38f299750d1a39a7a7698a28e3198d6d5d408cb`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- extra-container
- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)
- nix-init
- nixos-container
- nixpkgs-manual
- tests.lib-tests
