From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: separate frontend and backend packaging
Date: Fri, 04 Sep 2026 10:36:24 +0000
Message-ID: <558701.r5111886126@nixpkgs.nixlore.dev>
In-Reply-To: <558701@nixpkgs.nixlore.dev>
References: <558701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558701#pullrequestreview-5111886126
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, this is awesome!

Tested the module as well via curl to make sure frontend assets are being served correctly.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558701 --additional-package bazarr.tests`
Commit: `fe7f97f4c85a717fc673cefe5647575cd4adb3b0`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bazarr
- bazarr.tests.smoke-test

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
