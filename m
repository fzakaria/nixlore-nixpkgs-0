From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: use yj instead of remarshal for toml.generate
Date: Fri, 17 Apr 2026 07:39:12 +0000
Message-ID: <510585.c4266241151@nixpkgs.nixlore.dev>
In-Reply-To: <510585@nixpkgs.nixlore.dev>
References: <510585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510585#issuecomment-4266241151
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510585`
Commit: `7b2c5ede9acc5894b09d7ae0219bb77b6eeb2b5b`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- kanidmWithSecretProvisioning_1_7
- kanidm_1_7

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 12 packages built:

- kanidmWithSecretProvisioning_1_8
- kanidmWithSecretProvisioning_1_9
- kanidm_1_8
- kanidm_1_9
- nixfmt-tree
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.network
- tests.testers.lycheeLinkCheck.ok
- tests.writers.data.toml
