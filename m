From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add machine-learning.{host,port} options
Date: Mon, 30 Nov 2026 19:14:48 +0000
Message-ID: <595291.r6118816183@nixpkgs.nixlore.dev>
In-Reply-To: <595291@nixpkgs.nixlore.dev>
References: <595291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595291#pullrequestreview-6118816183
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems sensible to me, thanks! I agree with the comment you added. I'll wait on @dotlambda for merge.

There is one test failing evaluation, but that is unrelated. I'll fix it in a separate PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595291 --package immich.tests`
Commit: `2b4f28d5a2a72a225cd13b7aff740a768303bfd4`

---
### `x86_64-linux`

  ✅ 1 test built:

- immich.tests.immich

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
