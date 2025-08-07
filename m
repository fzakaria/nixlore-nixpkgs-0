From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artichoke: 0-unstable-2025-07-28 -> 0-unstable-2025-08-03
Date: Thu, 07 Aug 2025 13:39:04 +0000
Message-ID: <431729.r3097214115@nixpkgs.nixlore.dev>
In-Reply-To: <431729@nixpkgs.nixlore.dev>
References: <431729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431729#pullrequestreview-3097214115
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> ./bin/artichoke -e 'p 41.succ.upto(10**10).take(3)'
[42, 43, 44]
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431729`
Commit: `6bf4c20403a4d9665f36d86420d409477baf707d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- artichoke

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- artichoke

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- artichoke

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- artichoke

Reviewed-by: kachick <kachick@users.noreply.github.com>
