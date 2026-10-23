From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextCSV_XS: 1.62 -> 1.65
Date: Fri, 23 Oct 2026 12:41:41 +0000
Message-ID: <576159.r5628344301@nixpkgs.nixlore.dev>
In-Reply-To: <576159@nixpkgs.nixlore.dev>
References: <576159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576159#pullrequestreview-5628344301
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576159 --tests`
Commit: `b1e7858fd5e6ffd444563e1232f356cbcae24b5b`

---
### `x86_64-linux`

  ✅ 4 tests built:

- pgbadger.tests.version
- tectonic.tests.biber-compatibility
- tectonic.tests.nextonic
- tectonic.tests.workspace

  ✅ 22 packages built:

- biber
- hxtools
- parallel-full
- perlPackages.DBDCSV (perl5Packages.DBDCSV)
- perlPackages.SpreadsheetCSV (perl5Packages.SpreadsheetCSV)
- perlPackages.TextCSV_XS (perl5Packages.TextCSV_XS)
- pgbadger
- tectonic
- biber-for-tectonic
- biber-ms
- tests.texlive.allLanguages.luatex
- tests.texlive.allLanguages.latex
- bluespec
- tests.texlive.shebangs
- texliveBookPub
- texliveFull
- tests.texlive.binaries
- tests.texlive.allLanguages.etex
- tests.texlive.hyphen-base
- yosys-bluespec
- haskellPackages.reanimate
- texliveFullWithDocs

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
