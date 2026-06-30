From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] seaweedfs: 4.19 -> 4.36
Date: Tue, 30 Jun 2026 18:57:21 +0000
Message-ID: <535625.c4846979948@nixpkgs.nixlore.dev>
In-Reply-To: <535625@nixpkgs.nixlore.dev>
References: <535625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535625#issuecomment-4846979948
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind backporting the individual commits with `git cherry-pick -x ...`? It ensure traceability (and it will make the bot happy).

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
