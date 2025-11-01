From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Sat, 01 Nov 2025 04:16:53 +0000
Message-ID: <452792.c3475743747@nixpkgs.nixlore.dev>
In-Reply-To: <452792@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#issuecomment-3475743747
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also setting a security flag on this. A quick look shows multiple issues ([CVE-2025-26268](https://github.com/advisories/GHSA-w33v-rv28-x6m6), [CVE-2025-26269](https://github.com/advisories/GHSA-cqc2-rc24-647j), [CVE-2025-52935](https://github.com/advisories/GHSA-c6x7-hwq8-gfmj)…) and I'm guessing my 15 seconds search on a smartphone is incomplete

Those are all resolved, as is every other CVE I can find against dragonflydb.
