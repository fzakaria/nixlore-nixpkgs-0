From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.41.90 -> 0.43.110
Date: Mon, 20 Jul 2026 17:14:20 +0000
Message-ID: <495030.c5025021638@nixpkgs.nixlore.dev>
In-Reply-To: <495030@nixpkgs.nixlore.dev>
References: <495030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495030#issuecomment-5025021638
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master, bumped to the latest release (v0.43.110) and applied the review suggestion — CI is green now.

This already has a maintainer approval from @hauskens, but since the package isn't in `pkgs/by-name/` yet, it can't go through the merge bot and needs a committer. Happy to do the `by-name` migration in a follow-up so future bumps don't get stuck like this.

@SuperSandro2000  would you mind merging?
@jleroux98 sorry for the delay — should be ready now.
