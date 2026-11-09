From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 8.6.2 -> 8.6.3
Date: Mon, 09 Nov 2026 19:41:59 +0000
Message-ID: <585415.r5831656532@nixpkgs.nixlore.dev>
In-Reply-To: <585415@nixpkgs.nixlore.dev>
References: <585415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585415#pullrequestreview-5831656532
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, builds on x86_64-linux, works.

Changelog mentions the brotli CVE, but we use the (already updated) Nixpkgs brotli, so that's not relevant.

Reviewed-by: DeeUnderscore <DeeUnderscore@users.noreply.github.com>
