From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Mon, 12 Oct 2026 21:15:02 +0000
Message-ID: <517915.r5496007918@nixpkgs.nixlore.dev>
In-Reply-To: <517915@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#pullrequestreview-5496007918
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. Also spotted the `shrinker_enabled = true` bug in current stable/unstable and was wondering if really nobody noticed that already... 
which of course is not the case. But I think we should try to get this PR merged soon

Reviewed-by: axodentally <axodentally@users.noreply.github.com>
