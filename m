From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmtool: 0.2.4 -> 0.2.5-unstable-2025-02-06
Date: Sat, 09 May 2026 09:07:57 +0000
Message-ID: <517022.r4257478178@nixpkgs.nixlore.dev>
In-Reply-To: <517022@nixpkgs.nixlore.dev>
References: <517022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517022#pullrequestreview-4257478178
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds
- Verified that `$out/bin/ldmtool` opens the ldmtool shell
- Nit: Consider removing the leftover `fetchpatch` input

Reviewed-by: thunze <thunze@users.noreply.github.com>
