From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrangler: reduce output size
Date: Tue, 07 Jul 2026 04:12:36 +0000
Message-ID: <539141.c4900041055@nixpkgs.nixlore.dev>
In-Reply-To: <539141@nixpkgs.nixlore.dev>
References: <539141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539141#issuecomment-4900041055
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:
> 
>     * wrangler

`wrangler` has been broken on `aarch64-darwin` since May; see [Hydra](https://hydra.nixos.org/build/334261855)
