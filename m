From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] rucio: fix CVE-2026-58273
Date: Sat, 14 Nov 2026 04:31:48 +0000
Message-ID: <584659.r5901630375@nixpkgs.nixlore.dev>
In-Reply-To: <584659@nixpkgs.nixlore.dev>
References: <584659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584659#pullrequestreview-5901630375
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified upstream commit is in-tree of the upstream. Looks good. Next time use `fetchpatch` not `fetchpatch2` as `fetchpatch2` is weird and has issues.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
