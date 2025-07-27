From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.66 -> 0.9.67
Date: Sun, 27 Jul 2025 09:42:13 +0000
Message-ID: <427486.c3124267936@nixpkgs.nixlore.dev>
In-Reply-To: <427486@nixpkgs.nixlore.dev>
References: <427486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427486#issuecomment-3124267936
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/p4k9svwnxg9lf56b6mykcvp52nbhyc95-readest-pnpm-deps.drv':
>          specified: sha256-VOqFo06HV+XFjzR3l3klmR8vLXrG6KgD8UF9mQVf9uA=
>             got:    sha256-33HKMnIym0dan+q89Kx8KQ1PjFg5ZUTgzJNoQL7Jmao=
> ```
> 
> A little bit weird

Indeed, but Ofborg seems to be building this fine and it succeeds on my machine as well.
