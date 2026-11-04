From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Darwin packages that have never built successfully on Hydra
Date: Wed, 04 Nov 2026 14:47:32 +0000
Message-ID: <563742.c6633680678@nixpkgs.nixlore.dev>
In-Reply-To: <563742@nixpkgs.nixlore.dev>
References: <563742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563742#issuecomment-6633680678
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python314Packages.torchao` has been building on aarch64-darwin for quite some time. https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr++torchao+in%3Atitle

Hydra does confirm it [has been building since 1d ago](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.torchao.aarch64-darwin), 2 days after the fix PR was merged and reached unstable. included that PR as completed to the list, thanks.
