From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: set NixOS test rebuild label on all PRs that do so
Date: Thu, 23 Apr 2026 21:30:28 +0000
Message-ID: <512914.c4308295389@nixpkgs.nixlore.dev>
In-Reply-To: <512914@nixpkgs.nixlore.dev>
References: <512914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512914#issuecomment-4308295389
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative to this would be to raise the threshold to, like, 2k (1k isn't enough, as kernel updates can be more than that). Not sure if that would be better?
