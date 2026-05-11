From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-protocols: 0-unstable-2026-01-08 -> 0-unstable-2026-05-08
Date: Mon, 11 May 2026 04:18:33 +0000
Message-ID: <518711.c4417569067@nixpkgs.nixlore.dev>
In-Reply-To: <518711@nixpkgs.nixlore.dev>
References: <518711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518711#issuecomment-4417569067
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518711 --extra-nixpkgs-config '{ allowBroken = false; }' --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin`
Commit: `4ceb9efbb03033c9194ad3c96ca72ce70eef546a`

---
### `aarch64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 2 packages built:

- cosmic-protocols
- tests.config-nix-unit
