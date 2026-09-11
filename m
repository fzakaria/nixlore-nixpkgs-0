From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 11 Sep 2026 11:40:38 +0000
Message-ID: <547612.c5633884014@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#issuecomment-5633884014
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We had the same idea at the same time :D If you want you can extend/replace that test.

It looks good to me!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547612 --tests`
Commit: `feccedc4bf7aa9651b8258dd07e2b87ffad1cec1`

---
### `x86_64-linux`

  ✅ 5 tests built:

- pnpm_12.tests.pnpm.pnpm-empty-lockfile
- pnpm_12.tests.pnpm.pnpm-fixup-state-db
- pnpm_12.tests.version
- pnpm_12.tests.pnpm.opencloud.web
- pnpm_12.tests.pnpm.opencloud.idp-web

  ✅ 5 packages built:

- pnpm_12
- tests.pnpm.pnpm-workspaces.legacy (pnpm_12.tests.pnpm.pnpm-workspaces.legacy)
- tests.pnpm.pnpm-workspaces.structured (pnpm_12.tests.pnpm.pnpm-workspaces.structured)
- tests.pnpm.pnpm_11_v4 (pnpm_12.tests.pnpm.pnpm_11_v4)
- tests.pnpm.pnpm_12_v4 (pnpm_12.tests.pnpm.pnpm_12_v4)
