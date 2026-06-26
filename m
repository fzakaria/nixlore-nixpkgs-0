From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] nixosTests/cosmic: move core logic into a dedicated script
Date: Fri, 26 Jun 2026 12:35:10 +0000
Message-ID: <535620.c4809616563@nixpkgs.nixlore.dev>
In-Reply-To: <535620@nixpkgs.nixlore.dev>
References: <535620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535620#issuecomment-4809616563
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535620 --extra-nixpkgs-config '{ allowBroken = true; allowUnfree = true; }' --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin-noxwayland`
Commit: `e28f220794c92f99421649b8549224349fbd7d57`

---
### `aarch64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 1 package built:

- empty-pdf
