From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_u2f: fix usage with polkit 127
Date: Wed, 01 Apr 2026 23:49:57 +0000
Message-ID: <486044.c4173631393@nixpkgs.nixlore.dev>
In-Reply-To: <486044@nixpkgs.nixlore.dev>
References: <486044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486044#issuecomment-4173631393
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486044 --additional-package nixosTests.pam-u2f --additional-package nixosTests.pam-u2f-polkit`
Commit: `6ff6f6f143cbeb36fb873b28331026812a56cc0e`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.pam-u2f
- nixosTests.pam-u2f-polkit
