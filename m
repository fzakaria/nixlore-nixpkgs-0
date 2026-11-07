From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr: 2.87.01 -> 3.06.00
Date: Sat, 07 Nov 2026 08:37:57 +0000
Message-ID: <572724.c6704583926@nixpkgs.nixlore.dev>
In-Reply-To: <572724@nixpkgs.nixlore.dev>
References: <572724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572724#issuecomment-6704583926
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 572724`
Commit: [`41965c646b5b4ba8ed3226f8011398b5378051cb`](https://github.com/NixOS/nixpkgs/commit/41965c646b5b4ba8ed3226f8011398b5378051cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41965c646b5b4ba8ed3226f8011398b5378051cb..pull/572724/head))
Merge: [`38aefe6f44c1acceac4f48cd6980d8b9d4285f78`](https://github.com/NixOS/nixpkgs/commit/38aefe6f44c1acceac4f48cd6980d8b9d4285f78)

Logs: https://github.com/Mistyttm/nixpkgs-review-gha/actions/runs/42355276866/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- tdarr-node
- tdarr-server

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- tdarr

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- tdarr-node
- tdarr-server

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- tdarr

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- tdarr-node
- tdarr-server

  :x: 1 package failed to build:

- tdarr
