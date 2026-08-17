From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Mon, 17 Aug 2026 22:05:59 +0000
Message-ID: <553728.c5320810130@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728#issuecomment-5320810130
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not appreciate a rebase. The merge *base* should stay the same for now, because it makes comparisons on Hydra that much easier, or feasible at all. Keeping commit ranges in sync would be a pain, even with range-diff.
