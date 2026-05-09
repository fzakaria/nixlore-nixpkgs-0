From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmtool: 0.2.4 -> 0.2.5-unstable-2025-02-06
Date: Sat, 09 May 2026 09:10:16 +0000
Message-ID: <517022.c4412122397@nixpkgs.nixlore.dev>
In-Reply-To: <517022@nixpkgs.nixlore.dev>
References: <517022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517022#issuecomment-4412122397
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Diff LGTM
> * Verified that the package builds
> * Verified that `$out/bin/ldmtool` opens the ldmtool shell
> * Nit: Consider removing the leftover `fetchpatch` input

Good catch! `fetchpatch` removed.
