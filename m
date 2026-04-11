From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tandoor-recipes: 2.6.4 -> 2.6.6
Date: Sat, 11 Apr 2026 22:21:40 +0000
Message-ID: <509099.r4094292573@nixpkgs.nixlore.dev>
In-Reply-To: <509099@nixpkgs.nixlore.dev>
References: <509099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509099#pullrequestreview-4094292573
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works when cherry-picked on top of nixos-25.11.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package tandoor-recipes.passthru.tests`
Commit: `f2c44a02b1af44f5ca076bd85685808d85971305`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tandoor-recipes.passthru.tests.tandoor-recipes-media

  :white_check_mark: 2 packages built:

- tandoor-recipes.passthru.tests.tandoor-recipes
- tandoor-recipes.passthru.tests.tandoor-recipes-script-name

Reviewed-by: ryand56 <ryand56@users.noreply.github.com>
