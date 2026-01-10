From: "MrSn0wy" <MrSn0wy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Sat, 10 Jan 2026 11:04:40 +0000
Message-ID: <478196.c3732461831@nixpkgs.nixlore.dev>
In-Reply-To: <478196@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#issuecomment-3732461831
X-GitHub-Login: MrSn0wy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to nixpkgs! Looks good overall, just a few things. The second commit should also be prefixed with `nixos/tetrd` rather than `nixos/services.tetrd` (see the [conventions](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions)), and the PR should be renamed to something like `tetrd: 1.0.4 -> 1.3.1-1, modify module`.
> 
> PS: Since the package has no listed maintainers, would you consider becoming one? If you care about the package it's a great way to contribute, see https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

Thanks! I thought the module meant the full `services.tetrd` module, I will make the change. 
And I don't think I can be a maintainer, I don't daily use the software and don't have the software bought (I just used the 3 day trial lol), I only updated it for a friend since they rely on this. I might update it again in a blue moon if they say that it's broken again, but I won't really "maintain" it.
