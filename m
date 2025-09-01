From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pysam: 0.22.1-unstable-2024-10-30 -> 0.23.3
Date: Mon, 01 Sep 2025 11:50:18 +0000
Message-ID: <438849.r3173339401@nixpkgs.nixlore.dev>
In-Reply-To: <438849@nixpkgs.nixlore.dev>
References: <438849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438849#pullrequestreview-3173339401
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review passes, except tebreak. However it's not pysam-related, and that package doesn't build on current master either (for a different reason). So all in all, it improves a lot of packages. In addition, it works as a basis of my pending [PR to add kb-python](https://github.com/NixOS/nixpkgs/pull/438016). LGTM!

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
