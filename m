From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: apply upstream patch for security hardening
Date: Sat, 14 Mar 2026 14:38:58 +0000
Message-ID: <499524.c4060651354@nixpkgs.nixlore.dev>
In-Reply-To: <499524@nixpkgs.nixlore.dev>
References: <499524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499524#issuecomment-4060651354
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499524 --extra-nixpkgs-config '{ allowBroken = false; }' --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin`
Commit: `49f2295499564a48b566ad39a4b2303af9b2f7a8`

---
### `aarch64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland

  :white_check_mark: 2 packages built:

- cosmic-greeter
- nixpkgs-manual
