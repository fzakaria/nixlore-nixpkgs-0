From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.0 -> 5.6.2
Date: Mon, 05 Oct 2026 23:07:43 +0000
Message-ID: <570649.c6005069713@nixpkgs.nixlore.dev>
In-Reply-To: <570649@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649#issuecomment-6005069713
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently my nipkgs-review-gha run is now stuck somewhere in buildPhase. Perhaps it's a GitHub Actions issue?

@mdaniels5757 How exactly could you reproduce the hang on master? Also running on GitHub Actions in any way?

Edit: Ah well, just after I've tried to debug this for a while, scratching my head, I find this: https://www.githubstatus.com/incidents/3q1yb5m7ltvb
