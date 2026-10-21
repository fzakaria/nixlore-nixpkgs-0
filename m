From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Wed, 21 Oct 2026 08:26:17 +0000
Message-ID: <531687.c6311527416@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-6311527416
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 531687`
Commit: [`24255fd66455022312d5580785b23a21e22712cf`](https://github.com/NixOS/nixpkgs/commit/24255fd66455022312d5580785b23a21e22712cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24255fd66455022312d5580785b23a21e22712cf..pull/531687/head))
Merge: [`3b5bde7ece699e1b7717c248a6bf3d2b1164bd0a`](https://github.com/NixOS/nixpkgs/commit/3b5bde7ece699e1b7717c248a6bf3d2b1164bd0a)

Triggered by @stepbrobd (81826728)
Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/39564602421/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 7 packages failed to build:

- emacs-mozc
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- fcitx5-mozc-ut
- fcitx5-mozc
:white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 7 packages failed to build:

- emacs-mozc
- ibus-mozc (ibus-engines.mozc)
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- fcitx5-mozc
- fcitx5-mozc-ut
:white_check_mark: 1 package built:

- nixpkgs-manual
