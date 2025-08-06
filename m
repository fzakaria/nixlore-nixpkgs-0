From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt: 1.48 -> 1.49
Date: Wed, 06 Aug 2025 03:01:05 +0000
Message-ID: <430820.r3090259427@nixpkgs.nixlore.dev>
In-Reply-To: <430820@nixpkgs.nixlore.dev>
References: <430820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430820#pullrequestreview-3090259427
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> uname -sm
Linux x86_64

> nix run github:ryand56/nixpkgs/b402a71e4af2a6270221893093f168c85b2a1561#picocrypt
```
https://github.com/user-attachments/assets/246462c8-63a1-4272-b6a9-28707b1696bd

---

CLI is already updated in https://github.com/NixOS/nixpkgs/pull/430721.

The upstream owner will archive these repositories, but I don't think that's a blocker for this version update.

https://github.com/Picocrypt/Picocrypt/commit/5c735fba9977564912fe41d0cb133ddb2753c220

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430820`
Commit: `b402a71e4af2a6270221893093f168c85b2a1561`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picocrypt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- picocrypt

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- picocrypt

Reviewed-by: kachick <kachick@users.noreply.github.com>
