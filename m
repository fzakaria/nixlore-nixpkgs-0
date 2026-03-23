From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbconflux: fix build
Date: Mon, 23 Mar 2026 18:36:30 +0000
Message-ID: <502432.r3993816955@nixpkgs.nixlore.dev>
In-Reply-To: <502432@nixpkgs.nixlore.dev>
References: <502432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502432#pullrequestreview-3993816955
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Alternative would be dropping the package (last upstream activity was in 2019)
- Verified that all of `python3{12,13,14}Packages.nbconflux` build on `x86_64-linux`
- See the nixpkgs-review result for build results on other platforms

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
