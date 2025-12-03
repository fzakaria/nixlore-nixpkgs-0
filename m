From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] apptainer: 1.4.3 -> 1.4.4
Date: Wed, 03 Dec 2025 12:50:07 +0000
Message-ID: <467468.c3606706427@nixpkgs.nixlore.dev>
In-Reply-To: <467468@nixpkgs.nixlore.dev>
References: <467468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467468#issuecomment-3606706427
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467468 -a apptainer.tests.image-hello-cowsay`
Commit: [`bc9fc3437931d02c0466ab5637d39b8e49d94470`](https://github.com/NixOS/nixpkgs/commit/bc9fc3437931d02c0466ab5637d39b8e49d94470) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc9fc3437931d02c0466ab5637d39b8e49d94470..pull/467468/head))
Merge: [`21b7a647f46383083ff309e61ffa4701d16e15a4`](https://github.com/NixOS/nixpkgs/commit/21b7a647f46383083ff309e61ffa4701d16e15a4)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19894182894

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apptainer
- apptainer-overriden-nixos
- apptainer.tests.image-hello-cowsay

---
### `aarch64-linux`

  :x: 1 package failed to build:

- apptainer.tests.image-hello-cowsay

  :white_check_mark: 2 packages built:

- apptainer
- apptainer-overriden-nixos
