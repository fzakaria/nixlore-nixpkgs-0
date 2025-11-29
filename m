From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chit: regenerate lockfile, mark vulnerable
Date: Sat, 29 Nov 2025 04:03:08 +0000
Message-ID: <466128.c3590966892@nixpkgs.nixlore.dev>
In-Reply-To: <466128@nixpkgs.nixlore.dev>
References: <466128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466128#issuecomment-3590966892
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466128 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "chit-0.1.15" ]; }'`
Commit: `7c697b1de3aad6d1f9d97dbb95eee5e9c874086b`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chit
- nixpkgs-manual

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chit
- nixpkgs-manual

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- chit
- nixpkgs-manual

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- chit
- nixpkgs-manual
