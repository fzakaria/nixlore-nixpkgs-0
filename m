From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 20 Sep 2025 19:14:53 +0000
Message-ID: <443747.r3249204681@nixpkgs.nixlore.dev>
In-Reply-To: <443747@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#pullrequestreview-3249204681
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 🚀

`nixosTests.gophernicus` looks good, with //caps.txt and //server-status looking as expected.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443747`
Commit: `bbe77bd21cf3617e2314ad95a70327b3cacfd49c`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- gophernicus

Reviewed-by: felixalbrigtsen <felixalbrigtsen@users.noreply.github.com>
