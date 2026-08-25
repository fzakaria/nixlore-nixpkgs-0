From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-08-20
Date: Tue, 25 Aug 2026 13:06:55 +0000
Message-ID: <554614.c5410815698@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614#issuecomment-5410815698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `python3Packages.httpx2` fails (a test) on darwin now
>       https://hydra.nixos.org/build/343024991/step/3/log/tail
>       nix-review-tools say that this blocks around 2k jobs (mostly `python3*Packages` surely)
>       maintainer: @mweinelt (but feel free to suggest fixes, anyone)
>       Temporarily "fixed" in [921f175](https://github.com/NixOS/nixpkgs/commit/921f175c0ee0b07a873babcd7af9461039e465b4)

That works for me without issues 🤔
