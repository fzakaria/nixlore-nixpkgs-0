From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS vulnerabilities CVE-2026-34980 and CVE-2026-34990
Date: Wed, 08 Apr 2026 16:55:25 +0000
Message-ID: <507710.c4207969741@nixpkgs.nixlore.dev>
In-Reply-To: <507710@nixpkgs.nixlore.dev>
References: <507710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507710#issuecomment-4207969741
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so its patched, however the fix introduce more regressions. Also the commits don't even indicate they are fixes for CVEs.
https://github.com/OpenPrinting/cups/commit/399ad15e09

Regression:
https://github.com/OpenPrinting/cups/issues/1532
