From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstfmt: drop
Date: Tue, 04 Nov 2025 13:04:47 +0000
Message-ID: <455686.r3416377793@nixpkgs.nixlore.dev>
In-Reply-To: <455686@nixpkgs.nixlore.dev>
References: <455686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455686#pullrequestreview-3416377793
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also in nixpkgs we should rebase rather than merging. And we don't use conventional commits (`chore: ...`) because nixpkgs CI will try to build whatever comes before the `:`. Just use one commit to drop the package.
