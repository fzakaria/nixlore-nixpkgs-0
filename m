From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.2.60 -> 0.2.64
Date: Fri, 04 Sep 2026 10:01:22 +0000
Message-ID: <559838.r5111604634@nixpkgs.nixlore.dev>
In-Reply-To: <559838@nixpkgs.nixlore.dev>
References: <559838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559838#pullrequestreview-5111604634
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed the behavior in the following cases:

* My notebooks already linted by rumdl: No violations
* https://github.com/nrrb/tao-te-ching/tree/a0c7e0b5d54fde1a87c1000b744159e06b6e8efc: Some violations

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559838`
Commit: `ba2884b3a7f57775f395eef543b12712037ca860`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
