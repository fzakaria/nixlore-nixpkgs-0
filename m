From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 15:24:52 +0000
Message-ID: <577583.r5630502214@nixpkgs.nixlore.dev>
In-Reply-To: <577583@nixpkgs.nixlore.dev>
References: <577583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577583#pullrequestreview-5630502214
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I couldn't find other cacert.pem files in the output, so LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577583 --tests`
Commit: `9d9ab6b9b3d9610e55702f4874c8bb568e10a28f`

---
### `x86_64-linux`

  ✅ 1 test built:

- bazarr.tests.smoke-test

  ✅ 1 package built:

- bazarr

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
