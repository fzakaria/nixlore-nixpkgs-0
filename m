From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssd: enable __structuredAttrs, strictDeps
Date: Mon, 20 Jul 2026 14:02:11 +0000
Message-ID: <543831.c5023110938@nixpkgs.nixlore.dev>
In-Reply-To: <543831@nixpkgs.nixlore.dev>
References: <543831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543831#issuecomment-5023110938
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543831 --additional-package nixosTests.sssd-ldap`
Commit: `f6fc40834e75dd1d1ef642c39483487f1328f88c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- freeipa

  :white_check_mark: 1 test built:

- nixosTests.sssd-ldap

  :white_check_mark: 4 packages built:

- autofs5
- python313Packages.sss
- python314Packages.sss
- sssd
