From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.2.5 -> 2.2.6
Date: Sat, 07 Nov 2026 16:08:07 +0000
Message-ID: <584275.r5813488314@nixpkgs.nixlore.dev>
In-Reply-To: <584275@nixpkgs.nixlore.dev>
References: <584275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584275#pullrequestreview-5813488314
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**nitpick (non-blocking):** The commit message is missing `Diff:` and `Changelog:` lines.

Several previous opencode bumps include them ([744d7b7a3369](https://github.com/NixOS/nixpkgs/commit/744d7b7a33699704e85160f7f64282dc8e9aa463), [8117fff20097](https://github.com/NixOS/nixpkgs/commit/8117fff20097e840a7872c4c4e41a91fb3d81cf2)), and [CONTRIBUTING](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages) asks simple version updates to reference the changelog. This file hasn't been consistent about it, though.

```
Diff: https://github.com/anomalyco/opencode/compare/v2.2.5...v2.2.6
Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.2.6
```

Reviewed-by: DuskyElf <DuskyElf@users.noreply.github.com>
