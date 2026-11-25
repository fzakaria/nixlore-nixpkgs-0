From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] postgresql19Packages.vectorchord: fix build; cargo-pgrx_0_19_4: init at 0.19.4
Date: Wed, 25 Nov 2026 15:41:30 +0000
Message-ID: <592762.r6060707575@nixpkgs.nixlore.dev>
In-Reply-To: <592762@nixpkgs.nixlore.dev>
References: <592762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592762#pullrequestreview-6060707575
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592762 --tests`
Commit: `ea2950f8f9c119fb7d9e842bb5832f594ab739ce`

---
### `x86_64-linux`

  ✅ 5 tests built:

- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.vectorchord.tests.extension
- postgresqlPackages.vectorchord.tests.extension (postgresql18Packages.vectorchord.tests.extension)
- postgresql19Packages.vectorchord.tests.extension

  ✅ 6 packages built:

- cargo-pgrx_0_19_4
- postgresql15Packages.vectorchord
- postgresql17Packages.vectorchord
- postgresql16Packages.vectorchord
- postgresqlPackages.vectorchord (postgresql18Packages.vectorchord)
- postgresql19Packages.vectorchord

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
