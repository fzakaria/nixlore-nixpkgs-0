From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umami: 2.19.0 -> 3.0.0
Date: Sun, 09 Nov 2025 12:02:34 +0000
Message-ID: <459931.r3439864572@nixpkgs.nixlore.dev>
In-Reply-To: <459931@nixpkgs.nixlore.dev>
References: <459931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459931#pullrequestreview-3439864572
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deployed on my current umami instance, seems to be working fine

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459931 --additional-package umami.tests`
Commit: `729edfdd414d5073e698399e967fe8b04c0ff05a`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- umami
- umami.tests.umami
