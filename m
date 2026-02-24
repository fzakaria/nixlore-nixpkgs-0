From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 1.11.0 -> 1.13.1
Date: Tue, 24 Feb 2026 12:13:04 +0000
Message-ID: <487689.c3951330745@nixpkgs.nixlore.dev>
In-Reply-To: <487689@nixpkgs.nixlore.dev>
References: <487689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487689#issuecomment-3951330745
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have [built the world](https://cl.tvl.fyi/c/depot/+/14010) on TVL infra using this commit cherry-picked onto a known good nixos-unstable commit, testing builds against a wide range of heterogeneous NixOS systems and applications. Zero build failures (including on desktop systems).

I'm now trialing the commit on a personal machine, but it seems like everything is fine! Will approve later today unless I find any issues randomly.
