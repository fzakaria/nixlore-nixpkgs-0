From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] ramalama: add smoke tests for supported backends; make mlx-lm dependency darwin only
Date: Thu, 27 Aug 2026 01:09:31 +0000
Message-ID: <556871.c5433017507@nixpkgs.nixlore.dev>
In-Reply-To: <556871@nixpkgs.nixlore.dev>
References: <556871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556871#issuecomment-5433017507
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556871 --tests`
Commit: `62f6a99d4dace00e120fd50a1bae3b68b1528e72`

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama
