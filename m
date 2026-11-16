From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns-admin: 2026.08.1 -> 2026.11.3
Date: Mon, 16 Nov 2026 10:58:30 +0000
Message-ID: <586072.c6914507022@nixpkgs.nixlore.dev>
In-Reply-To: <586072@nixpkgs.nixlore.dev>
References: <586072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586072#issuecomment-6914507022
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586072 --additional-package nixosTests.powerdns-admin`
Commit: `cd37568fd70fad686d52e4abf0bbeb7b4bcf6d4a`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 tests built:

- nixosTests.powerdns-admin.mysql
- nixosTests.powerdns-admin.postgresql
- nixosTests.powerdns-admin.unix-listener

  :white_check_mark: 1 package built:

- powerdns-admin
