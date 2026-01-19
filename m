From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Mon, 19 Jan 2026 21:32:55 +0000
Message-ID: <481734.c3770181837@nixpkgs.nixlore.dev>
In-Reply-To: <481734@nixpkgs.nixlore.dev>
References: <481734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481734#issuecomment-3770181837
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-ran CI on both PRs linked above, along with the 3 other affected PRs (#481746, #481747, #380691). The eval/compare job now succeeds in all of them.
