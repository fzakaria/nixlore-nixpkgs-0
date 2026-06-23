From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kanidm_1_10: 1.10.3 -> 1.10.4
Date: Tue, 23 Jun 2026 14:06:42 +0000
Message-ID: <534467.c4780088608@nixpkgs.nixlore.dev>
In-Reply-To: <534467@nixpkgs.nixlore.dev>
References: <534467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534467#issuecomment-4780088608
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534467 --additional-package kanidm_1_10.tests`
Commit: `055175cde1e45eda143f3be12254c6ad7592d34a`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kanidmWithSecretProvisioning_1_10
- kanidm_1_10
- kanidm_1_10.tests.kanidm
- kanidm_1_10.tests.kanidm-provisioning

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- kanidm_1_10.tests.kanidm
- kanidm_1_10.tests.kanidm-provisioning

  :white_check_mark: 2 packages built:

- kanidmWithSecretProvisioning_1_10
- kanidm_1_10
