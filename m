From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pims: fix tests
Date: Sun, 31 May 2026 22:22:39 +0000
Message-ID: <526365.c4588276534@nixpkgs.nixlore.dev>
In-Reply-To: <526365@nixpkgs.nixlore.dev>
References: <526365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526365#issuecomment-4588276534
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While these all failures may be fixed in this PR, those packages were previously dependency-failure since pims didn't build. So I don't think it is regression.
