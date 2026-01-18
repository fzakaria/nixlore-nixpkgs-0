From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:20:04 +0000
Message-ID: <480395.r3675793969@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#pullrequestreview-3675793969
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM overall. A couple questions and minor nits, but I think we've got this to a good functional state over the last few iterations!

Testing in https://github.com/NixOS/nixpkgs/actions/runs/21102528097?pr=480436#summary-60689633319 seems to show everything working correctly.

@philiptaron it'd be great to have your thoughts on the diff too, especially as I'm a co-author and don't want to sign this off entirely on my own.
