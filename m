From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.aspy-refactor-imports: drop
Date: Mon, 25 May 2026 18:46:12 +0000
Message-ID: <524136.r4358316785@nixpkgs.nixlore.dev>
In-Reply-To: <524136@nixpkgs.nixlore.dev>
References: <524136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524136#pullrequestreview-4358316785
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

while drops are technically breaking, the package already didn't build before (was renamed, see non-backport PR) -> acceptable imo

Reviewed-by: jemand771 <jemand771@users.noreply.github.com>
