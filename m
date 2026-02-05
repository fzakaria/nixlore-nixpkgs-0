From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Thu, 05 Feb 2026 19:03:28 +0000
Message-ID: <487046.r3758691930@nixpkgs.nixlore.dev>
In-Reply-To: <487046@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#pullrequestreview-3758691930
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked at the other packages and the hook yet, only umami changes.

PS: nitpick, but the word after the `:` in the commit messages should be lowercase imo (e.g., `umami: migrate to pnpmBuidHook`)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487046 --additional-package umami.tests`
Commit: `efdd262cbd0a308d9dadd3a0c10685516acea336`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- nixpkgs-manual
- ocis
- pnpmBuildHook
- siyuan
- umami
- umami.tests.umami
