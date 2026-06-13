From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] supercollider: re-enable QtWebEngine and enable compiler optimizations
Date: Sat, 13 Jun 2026 21:14:10 +0000
Message-ID: <530004.c4699810866@nixpkgs.nixlore.dev>
In-Reply-To: <530004@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004#issuecomment-4699810866
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to close the PR. You can `git rebase -i HEAD~6` (or similar), then `drop` the commits you don't want, then force-push. I mean, you can do a new PR if you want to, but you don't have to
