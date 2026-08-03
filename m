From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add fractal, gtksourceview, inkscape, newsflash, papers, waybar
Date: Mon, 03 Aug 2026 08:17:24 +0000
Message-ID: <548611.c5163936945@nixpkgs.nixlore.dev>
In-Reply-To: <548611@nixpkgs.nixlore.dev>
References: <548611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548611#issuecomment-5163936945
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *temporarily **hydra-jobsets pending deletion
> […](#)
> On 2 August 2026 23:25:21 UTC, "Gaétan Lepage" ***@***.***> wrote: GaetanLepage left a comment ([NixOS/nixpkgs#548611](https://github.com/NixOS/nixpkgs/pull/548611)) Hi! This is not the file used to populate `cache.nixos-cuda.org`. Hydra jobs for https://hydra.nixos-cuda.org can be found in https://github.com/nixos-cuda/hydra-jobsets.

If `hydra-jobsets` repository is pending deletion and `release-cuda.nix` is not the file used to populate `cache.nixos-cuda.org` then what is `release-cuda.nix` used for currently and what will be used to populate `cache.nixos-cuda.org` in the future after `hydra-jobsets` is deleted?
Should I open a PR against https://github.com/nixos-cuda/hydra-jobsets instead for the time being?
