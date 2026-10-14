From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.15.2 -> 0.19.2
Date: Wed, 14 Oct 2026 12:00:41 +0000
Message-ID: <569010.c6167845848@nixpkgs.nixlore.dev>
In-Reply-To: <569010@nixpkgs.nixlore.dev>
References: <569010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569010#issuecomment-6167845848
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More important regressions (so far):
> 
> * [ ]  musl bootstrap
>   https://hydra.nixos.org/build/348845364
> * [ ]  `gnat`
>   https://hydra.nixos.org/build/348675339

Testing a fix in https://github.com/NixOS/patchelf/pull/672
