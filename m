From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 10.7 -> 10.9
Date: Tue, 26 May 2026 15:02:00 +0000
Message-ID: <524260.c4545379045@nixpkgs.nixlore.dev>
In-Reply-To: <524260@nixpkgs.nixlore.dev>
References: <524260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524260#issuecomment-4545379045
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like ofBorg doesn't have any aarch64-darwin buliders, and the results on x84_64-linux look OK (there's only oe non-deterministic timeout).

I will merge to unbreak Sage, but I'd greatly appreciate any reviews, which I will address on follow-up PRs.
