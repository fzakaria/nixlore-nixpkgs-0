From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 01:31:47 +0000
Message-ID: <429715.c3138290071@nixpkgs.nixlore.dev>
In-Reply-To: <429715@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#issuecomment-3138290071
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you wanting the UI portion to be a separate package? https://github.com/PancakeTAS/lsfg-vk/wiki/Building-from-source#building-lsfg-vk-ui-from-source

~I think it should be in this one as an optional (on by default).~ EDIT: I guess it'll have to be a separate package.

## `nixpkgs-review` result for [#429715](https://github.com/NixOS/nixpkgs/pull/429715)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429715`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16637524862

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lsfg-vk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lsfg-vk
