From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] maintainers: add yarn
Date: Sat, 01 Aug 2026 18:05:57 +0000
Message-ID: <548091.c5152707136@nixpkgs.nixlore.dev>
In-Reply-To: <548091@nixpkgs.nixlore.dev>
References: <548091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548091#issuecomment-5152707136
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally I prefer to keep maintainers and meta.maintainers up-to-date: otherwise when people need to file an issue, they will search on search.nixos.org (which defaults to stable), leading to not pinging the right people.

It's one less thing to backport if those new packages are backported.
