From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chit: regenerate lockfile, mark vulnerable
Date: Sat, 29 Nov 2025 04:07:14 +0000
Message-ID: <466127.c3590969062@nixpkgs.nixlore.dev>
In-Reply-To: <466127@nixpkgs.nixlore.dev>
References: <466127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466127#issuecomment-3590969062
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466127 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "chit-0.1.15" ]; }'`
Commit: `c000439b8d70f9e12a2e6334d6f82e73485dc3e1`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chit

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- chit

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- chit
