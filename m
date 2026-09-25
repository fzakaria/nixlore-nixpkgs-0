From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] cargo-llvm-cov: 0.8.5 -> 0.8.7
Date: Fri, 25 Sep 2026 08:05:51 +0000
Message-ID: <564333.c5829074178@nixpkgs.nixlore.dev>
In-Reply-To: <564333@nixpkgs.nixlore.dev>
References: <564333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564333#issuecomment-5829074178
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like there’s no Cargo.lock upstream, so it’s kinda a necessity…

Yes, they reject to add it to the repository... which puts the burden on packagers.
