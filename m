From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sat, 01 Aug 2026 00:46:58 +0000
Message-ID: <547296.r4833086076@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#pullrequestreview-4833086076
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can we have `strictDeps`/`__structuredAttrs` on each? Otherwise, looks good. Haven't noticed any issues in testing.

## :white_check_mark: `nixpkgs-review` result for [#547296](https://github.com/NixOS/nixpkgs/pull/547296)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547296`
Commit: [`7edc98166f842a9bf77b81e4c88ea4ec23c7cbca`](https://github.com/NixOS/nixpkgs/commit/7edc98166f842a9bf77b81e4c88ea4ec23c7cbca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7edc98166f842a9bf77b81e4c88ea4ec23c7cbca..pull/547296/head))
Merge: [`c83e689c321144a4bd440fb70a1522a22e729e04`](https://github.com/NixOS/nixpkgs/commit/c83e689c321144a4bd440fb70a1522a22e729e04)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/30676104652/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- amethyst-mod-manager
- python313Packages.libloot
- python314Packages.libloot

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- amethyst-mod-manager
- python313Packages.libloot
- python314Packages.libloot

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
