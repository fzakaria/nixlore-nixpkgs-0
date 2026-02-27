From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: 1.0.0 -> 1.1.0
Date: Fri, 27 Feb 2026 16:44:39 +0000
Message-ID: <494658.r3867946185@nixpkgs.nixlore.dev>
In-Reply-To: <494658@nixpkgs.nixlore.dev>
References: <494658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494658#pullrequestreview-3867946185
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494658 --additional-package postgresql13Packages.vectorchord.tests --additional-package postgresql17Packages.vectorchord.tests --additional-package postgresql16Packages.vectorchord.tests --additional-package immich.tests --additional-package postgresql18Packages.vectorchord.tests --additional-package postgresql15Packages.vectorchord.tests`
Commit: `48e1691c78ff410fd372f2f5190185e01798d161`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- postgresql13Packages.vectorchord.tests

  :white_check_mark: 12 packages built:

- immich.tests.immich
- immich.tests.immich-vectorchord-migration
- immich.tests.immich-vectorchord-reindex
- postgresql14Packages.vectorchord
- postgresql15Packages.vectorchord
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord
- postgresql16Packages.vectorchord.tests.extension
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)
- postgresql17Packages.vectorchord.tests.extension
- postgresql18Packages.vectorchord
- postgresql18Packages.vectorchord.tests.extension

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
