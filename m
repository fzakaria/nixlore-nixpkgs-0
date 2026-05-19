From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Tue, 19 May 2026 14:25:05 +0000
Message-ID: <519448.c4488742007@nixpkgs.nixlore.dev>
In-Reply-To: <519448@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#issuecomment-4488742007
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519448 --extra-nixpkgs-config '{ allowBroken = false; }' --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic`
Commit: `26087cf158dfc13702b84316f2593f13b726d128`

---
### `aarch64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland
